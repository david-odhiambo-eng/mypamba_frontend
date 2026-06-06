
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mypamba/dates/get_date_id.dart';
import '../dates/create_dates.dart';
import '../dates/delete_dates.dart';
import '../dates/retrieve_dates.dart';
import '../periodState/update_period_state.dart';
import '../sharedPreference/dates_prefs.dart';
import '../sharedPreference/shared_prefs.dart';

class Partner extends StatefulWidget {
  const Partner({super.key});

  @override
  State<Partner> createState() => _PartnerState();
}

class _PartnerState extends State<Partner> {
  // Getting user Id from shared preferences
  Future<String?> _getUserId() => getUserId();
  final Map<String, dynamic> _storeDates = {};
  late String dateId;
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Padding(padding: EdgeInsets.all(12),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              _showImageAndContents(
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: ()async{
                        //this is the id to be copied
                        //await _retrieveDateId();
                        //dateId = _storeDates['datesTableId'];
                        final userId = await _getUserId();
                        Clipboard.setData(ClipboardData(text: '$userId'));
                        _showMessage(
                            message: 'Code copied successfully.\nSend the code to your partner',
                            color: Colors.green);

                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: Colors.white.withOpacity(0.35)),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withOpacity(0.12),
                              Colors.white.withOpacity(0.12)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.copy, color: Colors.white,size: 30,),
                              SizedBox(width: 8),
                              Text(
                                'Link partner',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                    color: Colors.white
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  textOne: 'Mypamba for partners',
                  textTwo: 'Let your partner be in the know',
                  textThree: 'Let him understand your cycle',
                  textFour: 'Make use of your safe days together',
                  textFive: 'Have a planned sex life together',
                  imagePath: 'assets/images/partner.jpg', color: Colors.white
              ),

              Padding(padding: EdgeInsets.all(12),
                child: _revokeAccess(),
              ),


              SizedBox(height: 10,),
              _showImageAndContents(
                  null,
                  textOne: 'What your partner sees',
                  textTwo: 'Your entire cycle',
                  textThree: 'He has limited access',
                  textFour: ' ',
                  textFive: 'He cannot edit your cycle',
                  imagePath: 'assets/images/partner_view.png', color: Colors.white
              ),
              SizedBox(height: 20,),
              _showImageAndContents(
                  null,
                  textOne: 'What you see',
                  textTwo: 'Your entire cycle',
                  textThree: 'Full access',
                  textFour: 'Choose when to revoke access ',
                  textFive: 'You can change your cycle',
                  imagePath: 'assets/images/owner.png', color: Colors.white
              ),

            ],
          ),
        )
    ));
  }

  //deleting partner record
  Future<void> _deleteDates()async{
    try{
      final dateId = await getDateIdF();
      final userId = await _getUserId();
      final response = await deleteServerDates(
        userId: userId!,
      );
      if(response.success){
        _showMessage(
            message: 'Previous record deleted',
            color: Colors.green
        );
      }else{
        _showMessage(
            message: 'Previous record not deleted',
            color: Colors.red
        );
      }
    }catch(e){
      _showMessage(
          message: '$e',
          color: Colors.red
      );
    }
  }

  //common elevated button
  Widget _revokeAccess(){
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () => _removePartner(),
        icon: const Icon(Icons.person_remove_outlined, color: Colors.redAccent, size: 20),
        label: const Text(
          'Remove partner',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.redAccent,
            letterSpacing: 0.3,
          ),
        ),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: const BorderSide(color: Colors.redAccent, width: 0.8),
          backgroundColor: Colors.redAccent.withOpacity(0.06),
        ),
      ),
    );
  }
  //message feedback
  void _showMessage({required String message, required Color color}){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: color,
        content: Text(message)));
  }

  //Widget for image and its contents
  Widget _showImageAndContents(
      Widget? linkButton,{
        required String textOne,
        required String textTwo,
        required String textThree,
        required String textFour,
        required String textFive,
        required String imagePath,
        required Color color
      }
      ){
    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image
            Image.asset(
              imagePath,
              fit: BoxFit.cover,
            ),

            // Gradient overlay (better than background gradient)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Color(0xFF2A1B3D).withOpacity(0.8),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Padding(padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 60,),
                  Text(textOne,style: TextStyle(color: color),),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Icon(Icons.check, color:  Colors.purple,),
                      SizedBox(width: 5,),
                      Text(textTwo,style: TextStyle(color: color),),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Icon(Icons.check, color:  Colors.purple,),
                      SizedBox(width: 5,),
                      Text(textThree,style: TextStyle(color: color),),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Icon(Icons.check, color:  Colors.purple,),
                      SizedBox(width: 5,),
                      Text(textFour,style: TextStyle(color: color),),
                    ],
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Icon(Icons.check, color:  Colors.purple,),
                      SizedBox(width: 5,),
                      Text(textFive,style: TextStyle(color: color),),
                    ],
                  ),
                  SizedBox(height: 20,),
                  ?linkButton

                ],
              ),
            )
          ],
        ),
      ),
    );
  }

//confirm delete
  //delete dialog
  void _removePartner() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: const [
            Icon(
              Icons.warning_amber_rounded,
              color: Colors.red,
              size: 28,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Remove partner',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: const Text(
          'Are you sure you want to remove your partner? This action cannot be undone.',
          style: TextStyle(fontSize: 15),
        ),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        actions: [
          OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              final userId = await _getUserId();
              await updatePeriodState(userId: userId!, status: 'empty');
              Navigator.pop(context);
            },
            icon: const Icon(Icons.delete),
            label: const Text('Delete'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

}