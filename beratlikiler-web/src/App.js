import React, { useEffect, useState } from 'react';
import axios from 'axios';
import Stats from './Components/Stats';

function App() {
  // BAŞLANGIÇ VERİLERİ (API ve LocalStorage boşsa görünecekler)
  const initialData = [
    { productId: 101, productName: "Mardin Derik Zeytinyağı", price: 350, stock: 45 },
    { productId: 102, productName: "Tescilli Afyon Kaymağı", price: 220, stock: 15 },
    { productId: 103, productName: "Kızıltepe Kırmızı Mercimeği", price: 85, stock: 120 }
  ];

  const [products, setProducts] = useState(() => {
    const saved = localStorage.getItem('beratli_kiler_data');
    return saved ? JSON.parse(saved) : initialData;
  });

  const [newName, setNewName] = useState('');
  const [newPrice, setNewPrice] = useState('');
  const [newStock, setNewStock] = useState('');
  const [editingId, setEditingId] = useState(null);

  const API_URL = 'https://localhost:7075/api/Products';

  // VERİ ÇEKME MANTIĞI
  const fetchProducts = () => {
    axios.get(API_URL)
      .then(res => {
        setProducts(res.data);
        localStorage.setItem('beratli_kiler_data', JSON.stringify(res.data));
      })
      .catch(err => {
        console.warn("API Bağlantısı kurulamadı, yerel hafıza kullanılıyor.");
        // API hatası durumunda LocalStorage'dan devam et
        const saved = localStorage.getItem('beratli_kiler_data');
        if (saved) setProducts(JSON.parse(saved));
      });
  };

  useEffect(() => { fetchProducts(); }, []);

  // VERİ KAYDETME / GÜNCELLEME MANTIĞI
  const addOrUpdate = (e) => {
    e.preventDefault();
    const data = { 
        productName: newName, 
        price: parseFloat(newPrice), 
        stock: parseInt(newStock), 
        categoryId: 1 
    };
    
    // API'YE GÖNDERMEYİ DENE
    if (editingId) {
      axios.put(`${API_URL}/${editingId}`, { ...data, productId: editingId })
        .then(() => fetchProducts())
        .catch(() => {
           // API YOKSA YERELDE GÜNCELLE
           const updated = products.map(p => p.productId === editingId ? { ...p, ...data } : p);
           updateLocal(updated);
        });
    } else {
      axios.post(API_URL, data)
        .then(() => fetchProducts())
        .catch(() => {
           // API YOKSA YERELE EKLE
           const newProd = { ...data, productId: Date.now() };
           updateLocal([...products, newProd]);
        });
    }
    reset();
  };

  const updateLocal = (newArray) => {
    setProducts(newArray);
    localStorage.setItem('beratli_kiler_data', JSON.stringify(newArray));
    alert("İşlem yerel hafızaya kaydedildi (API bağlantısı yok).");
  };

  const startEdit = (p) => {
    setEditingId(p.productId);
    setNewName(p.productName);
    setNewPrice(p.price);
    setNewStock(p.stock);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const deleteProduct = (id) => {
    if(window.confirm("Bu ürün envanterden kalıcı olarak silinecektir. Onaylıyor musunuz?")) {
      axios.delete(`${API_URL}/${id}`)
        .then(() => fetchProducts())
        .catch(() => {
           // API YOKSA YERELDEN SİL
           const filtered = products.filter(p => p.productId !== id);
           updateLocal(filtered);
        });
    }
  };

  const reset = () => { setEditingId(null); setNewName(''); setNewPrice(''); setNewStock(''); };

  const getUnit = (productName) => {
    const name = productName.toLowerCase();
    if (name.includes("zeytinyağı") || name.includes("şerbet") || name.includes("ekşisi") || name.includes("su")) return "Litre";
    if (name.includes("mercimeği") || name.includes("mercimek") || name.includes("un") || name.includes("kaymağı") || name.includes("baharat") || name.includes("bulgur") || name.includes("tozu")) return "Kg";
    return "Adet";
  };

  const styles = {
    body: {
      padding: '50px 20px',
      backgroundColor: '#3e2a1a', 
      backgroundImage: `linear-gradient(30deg, #4b3621 12%, transparent 12.5%, transparent 87%, #4b3621 87.5%, #4b3621), linear-gradient(150deg, #4b3621 12%, transparent 12.5%, transparent 87%, #4b3621 87.5%, #4b3621), linear-gradient(60deg, #5c4033 25%, transparent 25.5%, transparent 75%, #5c4033 75.5%, #5c4033)`,
      backgroundSize: '80px 140px',
      minHeight: '100vh',
      fontFamily: 'serif'
    },
    panel: {
      maxWidth: '900px', margin: '0 auto', backgroundColor: '#f4e7d3', 
      padding: '40px', borderRadius: '2px', boxShadow: '0 15px 35px rgba(0,0,0,0.6)',
      border: '8px solid #b39b73'
    }
  };

  return (
    <div style={styles.body}>
      <div style={styles.panel}>
        
        <header style={{ textAlign: 'center', marginBottom: '40px', borderBottom: '1px solid #b39b73', paddingBottom: '20px' }}>
          <h1 style={{ color: '#4b3621', fontSize: '36px', textTransform: 'uppercase', letterSpacing: '2px' }}>Beratlı Kiler</h1>
          <p style={{ color: '#6f4e37', fontStyle: 'italic' }}>Tescilli Geleneksel Ürün Envanter Sistemi</p>
        </header>

        <Stats total={products.length} lowStock={products.filter(p => p.stock < 20).length} />

        <section style={{ backgroundColor: 'rgba(179, 155, 115, 0.1)', padding: '25px', marginBottom: '40px', border: '1px solid #b39b73' }}>
          <h2 style={{ fontSize: '18px', color: '#4b3621', marginBottom: '20px' }}>
            {editingId ? "Ürün Bilgilerini Güncelle" : "Yeni Ürün Kaydı"}
          </h2>
          <form onSubmit={addOrUpdate} style={{ display: 'flex', gap: '10px', flexWrap: 'wrap' }}>
            <input type="text" placeholder="Ürün Adı" value={newName} onChange={e => setNewName(e.target.value)} required style={{ flex: 2, padding: '10px', border: '1px solid #b39b73' }} />
            <input type="number" placeholder="Fiyat (TL)" value={newPrice} onChange={e => setNewPrice(e.target.value)} required style={{ width: '110px', padding: '10px', border: '1px solid #b39b73' }} />
            <input type="number" placeholder="Stok" value={newStock} onChange={e => setNewStock(e.target.value)} required style={{ width: '100px', padding: '10px', border: '1px solid #b39b73' }} />
            <button type="submit" style={{ backgroundColor: '#7e262c', color: '#f4e7d3', border: 'none', padding: '10px 20px', cursor: 'pointer', fontWeight: 'bold' }}>
              {editingId ? "GÜNCELLE" : "KAYDET"}
            </button>
            {editingId && <button onClick={reset} style={{ padding: '10px', cursor: 'pointer', border: '1px solid #ccc', background: 'none' }}>İptal</button>}
          </form>
        </section>

        <h2 style={{ fontSize: '18px', color: '#4b3621', marginBottom: '20px', borderBottom: '1px solid #b39b73' }}>Kiler Mevcudatı</h2>
        
        {products.map(p => (
          <div key={p.productId} style={{ display: 'flex', justifyContent: 'space-between', padding: '15px', borderBottom: '1px solid #d4af37', alignItems: 'center' }}>
            <div>
              <span style={{ fontSize: '17px', fontWeight: 'bold', color: '#3e2a1a' }}>{p.productName}</span>
              <div style={{ color: '#6f4e37', fontSize: '14px' }}>
                Fiyat: {p.price} TL | Stok: {p.stock} {getUnit(p.productName)}
              </div>
            </div>
            <div>
              <button onClick={() => startEdit(p)} style={{ background: '#b39b73', color: '#fff', border: 'none', padding: '6px 15px', marginRight: '5px', cursor: 'pointer' }}>DÜZENLE</button>
              <button onClick={() => deleteProduct(p.productId)} style={{ background: 'none', color: '#7e262c', border: '1px solid #7e262c', padding: '5px 15px', cursor: 'pointer' }}>SİL</button>
            </div>
          </div>
        ))}

        <footer style={{ marginTop: '50px', padding: '20px', fontSize: '13px', color: '#4b3621', fontStyle: 'italic', borderTop: '1px dashed #b39b73' }}>
          <strong>Gastronomik Sürdürülebilirlik:</strong> Bu sistem, Mardin ve Osmanlı mutfak kültürüne ait tescilli gıdaların takibi amacıyla kurgulanmıştır.
        </footer>
      </div>
    </div>
  );
}

export default App;
