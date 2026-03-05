//
//  SupabaseManager.swift
//  CaritasP1
//
//  Created by Alumno on 04/11/25.
//

import Foundation
import Supabase
import Combine

final class SupabaseManager : ObservableObject{
    static let shared = SupabaseManager()
    let client: SupabaseClient
    
    private init(){
        client = SupabaseClient(supabaseURL:URL(string:"https://mfctfjocblsohtdxhpzr.supabase.co")!, supabaseKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1mY3Rmam9jYmxzb2h0ZHhocHpyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIyNzcwOTEsImV4cCI6MjA3Nzg1MzA5MX0.A65ihYQA3Cxz-RyuQlG9xvua5aVgSKFx_prUjqqkKEU")
    }
}
