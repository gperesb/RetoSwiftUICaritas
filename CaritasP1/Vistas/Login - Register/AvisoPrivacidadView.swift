//
//  AvisoPrivacidadView.swift
//  CaritasP1
//
//  Created by Ale Ordaz on 28/11/25.
//

import SwiftUI

struct AvisoPrivacidadView: View {
    var body: some View {
        ScrollView {
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(width: 300, height: 300)
                
            Text("""
            CÁRITAS DE MONTERREY, A.B.P., hace de su conocimiento el presente Aviso de Privacidad de acuerdo a lo dispuesto por la Ley Federal de Protección de Datos Personales en Posesión de los Particulares (LFPDPPP) y su Reglamento, para informarle cuáles son los datos personales que podemos obtener, sus finalidades, así como los términos en que los estaremos utilizando, buscando garantizar su confidencialidad y protección de acuerdo a las medidas de seguridad físicas, técnicas y administrativas que hemos dispuesto para dicho fin.

            Se cuidarán en todo momento los datos personales de nuestros beneficiarios, donantes, voluntarios, prestadores de servicio social y personal que labora en nuestra institución.

            ¿Quién es el responsable de proteger los Datos Personales recabados?

            CÁRITAS DE MONTERREY, A.B.P con domicilio en FRANCISCO G. SADA PTE 2810 OBISPADO MONTERREY, NUEVO LEON, MEXICO 64040 es responsable de recabar sus datos personales, del uso que se le dé a los mismos y de su protección.

            ¿Para qué fines utilizaremos sus datos personales?

            • Captación de donativos  
            • Registro de donantes y pagos en línea  
            • Trámite de recibo deducible  
            • Difusión de información de áreas de servicio y campañas  
            • Donativos directos: únicos y/o recurrentes  
            • Invitaciones a campañas y nuevos programas  
            • Programas de apadrinamiento  
            • Voluntariado  
            • Generación de bases de datos  

            Finalidades secundarias:

            • Evaluar la calidad del servicio  
            • Envío de boletines electrónicos  
            • Mercadotecnia o publicidad  
            • Estudios sobre hábitos de consumo  

            ¿Cómo puede limitar el uso de sus datos personales para finalidades secundarias?

            Envíe su negativa al correo: caritas@caritas.org.mx

            Cambios al Aviso de Privacidad:

            Cualquier cambio será notificado a través de nuestro sitio web.

            Derechos A.R.C.O.:

            El titular puede ejercer sus derechos de acceso, rectificación, cancelación y oposición mediante aviso por escrito en nuestras oficinas, debidamente identificado.

            Fecha de última actualización: 08/01/2025
            """)
            .padding()
            .font(.body)
            .foregroundColor(.primary)
        }
    }
}

#Preview {
    AvisoPrivacidadView()
}
