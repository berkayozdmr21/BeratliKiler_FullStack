import React from 'react';

const Stats = ({ total, lowStock }) => {
  return (
    <div style={{ display: 'flex', gap: '20px', marginBottom: '35px' }}>
      <div style={{ 
        flex: 1, padding: '20px', 
        backgroundColor: '#7e262c', 
        color: '#f4e7d3', 
        borderRadius: '4px', 
        textAlign: 'center',
        border: '1px solid #b39b73'
      }}>
        <h4 style={{ margin: 0, fontSize: '13px', textTransform: 'uppercase' }}>Toplam Ürün Çeşidi</h4>
        <p style={{ fontSize: '32px', fontWeight: 'bold', margin: '10px 0' }}>{total}</p>
      </div>
      
      <div style={{ 
        flex: 1, padding: '20px', 
        backgroundColor: '#a67c52', 
        color: '#fff', 
        borderRadius: '4px', 
        textAlign: 'center',
        border: '1px solid #b39b73'
      }}>
        <h4 style={{ margin: 0, fontSize: '13px', textTransform: 'uppercase' }}>Kritik Stok Seviyesi</h4>
        <p style={{ fontSize: '32px', fontWeight: 'bold', margin: '10px 0' }}>{lowStock}</p>
      </div>
    </div>
  );
};

export default Stats;