import 'package:flutter/material.dart';
import 'package:flutter_pageviewer/custom_dialog_success.dart';

class Deliveryform extends StatefulWidget {
  const Deliveryform({super.key});

  @override
  State<Deliveryform> createState() => _DeliveryformState();
}

class _DeliveryformState extends State<Deliveryform> {
  final List<String> cities =[
 'Lahore',
 'Islamabad',
 'Multan',
 'Bahawalpur',
 'Lodhran',
 'Karachi'
  ];

  String? selectedCity ;

  Widget textField({
    required String label,
    required IconData icon,
    TextInputType keyboardType =TextInputType.text,
  }){return Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextFormField(
      keyboardType: keyboardType,
      style: const TextStyle(
        color: Colors.white
      ),
      validator: (value) {
        if(value ==null ||  value.trim().isEmpty){
          return 'Required';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Colors.grey
        ),
        prefixIcon: Icon(icon,
        color: Colors.orange),
        filled: true,
        fillColor: const Color(0xff2A2A2A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Colors.orange,
            width: 2,
          )
        )
      ),
    ),
  );

  }




  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff1E1E1E),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            'Delivery Information',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          textField(
            label: 'Full Name', 
            icon: Icons.person,
            ),
            
            textField(
            label: 'Phone Number', 
            icon: Icons.phone,
            keyboardType: TextInputType.phone
            ),
            
            // textField(
            // label: 'House NO', 
            // icon: Icons.home,
            // ),
            
            textField(
            label: 'Street Address', 
            icon: Icons.location_on,
            ),

            Padding(padding: 
            EdgeInsets.only(bottom: 16),
            child: DropdownButtonFormField(
              value: selectedCity,
              isExpanded: true,
              dropdownColor: Color(0xff2A2A2A),
              iconEnabledColor: Colors.orange,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'City',
                floatingLabelBehavior: FloatingLabelBehavior.auto,
                labelStyle: const TextStyle(
                  color: Colors.grey,
                ),
                prefixIcon: const Icon(Icons.location_city,
                color: Colors.orange,
                ),
                filled: true,
                fillColor: const Color(0xff2A2A2A),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(
                    color: Colors.orange,
                    width: 2,
                  )
                ),
              
              ),
              items:cities.map((city){
                return DropdownMenuItem(
                  value: city,
                  child: Text(city),
                );
              }).toList(),
              validator: (value){
                if(value == null){
                  return 'Select a city';
                }
                return null;
              },
              
               onChanged: (value) {
                 setState(() {
                   selectedCity =value;
                 });
               },
               ),
            ),
            textField(
              label: 'Postal Code',
             icon: Icons.markunread_mailbox,
             keyboardType: TextInputType.number
             ),

             const SizedBox(height: 10,),

             TextFormField(
              maxLines: 3,
              style: const TextStyle(
                color: Colors.white
              ),
              decoration: InputDecoration(
                labelText: 'Special Instructions',
                hintText: 'Extra cheese,no onions...',
                labelStyle: TextStyle(
                  color: Colors.grey,
                ),
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Padding(padding: EdgeInsets.only(bottom: 30),
                child: Icon(Icons.notes,
                color: Colors.orange,),
                ),
                filled: true,
                fillColor: Color(0xff2A2A2A),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(
                    color: Colors.orange,
                    width: 2,
                  )
                ),
              ),
             ),

             
        ],
      ),
    );
  }
}