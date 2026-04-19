import React, { useEffect, useState } from 'react';
import axios from 'axios';
import Stats from './Components/Stats';

function App() {
  const [products, setProducts] = useState([]);
  const [newName, setNewName] = useState('');
  const [newPrice, setNewPrice] = useState('');
  const [newStock, setNewStock] = useState('');
  const [editingId, setEditingId] = useState(null);

  const fetchProducts = () => {
    axios.get('https://localhost:7075/api/Products')
      .then(res => setProducts(res.data))
      .catch(err => console.error("Envanter Bağlantı Hatası:", err));
  };

  useEffect(() => { fetchProducts(); }, []);

  const addOrUpdate = (e) => {
    e.preventDefault();
    const data = { 
        productName: newName, 
        price: parseFloat(newPrice), 
        stock: parseInt(newStock), 
        categoryId: 1 
    };
    
    if (editingId) {
      axios.put(`https://localhost:7075/api/Products/${editingId}`, { ...data, productId: editingId })
        .then(() => { fetchProducts(); reset(); });
    } else {
      axios.post('https://localhost:7075/api/Products', data)
        .then(() => { fetchProducts(); reset(); });
    }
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
      axios.delete(`https://localhost:7075/api/Products/${id}`)
        .then(() => fetchProducts());
    }
  };

  const reset = () => { setEditingId(null); setNewName(''); setNewPrice(''); setNewStock(''); };

  // GÜNCELLENMİŞ GASTRONOMİK BİRİM MANTIĞI
  const getUnit = (productName) => {
    const name = productName.toLowerCase();
    // Sıvı ürünler
    if (name.includes("zeytinyağı") || name.includes("şerbet") || name.includes("ekşisi") || name.includes("su")) {
      return "Litre";
    } 
    // Katı/Bakliyat ürünler (Kızıltepe Mercimeği buraya dahil edildi)
    else if (name.includes("mercimeği") || name.includes("mercimek") || name.includes("un") || name.includes("kaymağı") || name.includes("baharat") || name.includes("bulgur") || name.includes("tozu")) {
      return "Kg";
    }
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