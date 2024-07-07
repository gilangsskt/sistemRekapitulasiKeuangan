/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.penvis.swing;

import java.awt.Component;
import javax.swing.JTable;
import javax.swing.table.DefaultTableCellRenderer;


public class Table extends JTable{

    public Table() {
        setShowHorizontalLines(true);
        setRowHeight(40);
        getTableHeader().setDefaultRenderer(new DefaultTableCellRenderer(){
            @Override
            public Component getTableCellRendererComponent(JTable table, Object value, boolean isSelected, boolean hasFocus, int row, int column) {
                    TableHeader header = new TableHeader(value + "");
                    
                    return header;
            }
            
        
        });
        
    }
    
    
}
