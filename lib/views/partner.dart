
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mypamba/dates/get_date_id.dart';
import '../dates/create_dates.dart';
import '../dates/delete_dates.dart';
import '../dates/retrieve_dates.dart';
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
                        await _retrieveDateId();
                        dateId = _storeDates['datesTableId'];
                        final userId = await _getUserId();
                        Clipboard.setData(ClipboardData(text: '$userId.$dateId'));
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
        onPressed: () => _deleteOneRecord(),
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
  void _deleteOneRecord() {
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
              deleteAllDateRecords();
              await _retrieveServerDates();
              await _createDates();
              await _deleteDates();
              await _retrieveDateId();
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
//retrieving date id
  Future<void> _retrieveDateId()async{
    final userId = await _getUserId();
    try{
      final response = await retrieveDateId(userId: userId!);
      final dateId = response.dateId;
      _storeDates['datesTableId'] =  dateId;
    }catch(e){
      throw Exception('$e');
    }
  }

//retrieving dates

  Future<void> _retrieveServerDates() async {
    final userId = await _getUserId();
    final dateId = await getDateIdF();
    if (userId == null) {
      _showMessage(message: 'User not logged in', color: Colors.red);
      return;
    } else if (dateId == null) {
      try {
        final dates = await retrievePeriodDates(userId: userId);
        if (dates.success) {
          setState(() {
            // Early ovulation
            _storeDates['earlyOvulation'] = DateTime.parse(dates.earlyOvulation);
            _storeDates['eo2'] = DateTime.parse(dates.eo2);
            _storeDates['eo3'] = DateTime.parse(dates.eo3);
            _storeDates['eo4'] = DateTime.parse(dates.eo4);
            _storeDates['eo5'] = DateTime.parse(dates.eo5);
            _storeDates['eo6'] = DateTime.parse(dates.eo6);
            _storeDates['eo7'] = DateTime.parse(dates.eo7);
            _storeDates['eo8'] = DateTime.parse(dates.eo8);
            _storeDates['eo9'] = DateTime.parse(dates.eo9);
            _storeDates['eo10'] = DateTime.parse(dates.eo10);
            _storeDates['eo11'] = DateTime.parse(dates.eo11);
            _storeDates['eo12'] = DateTime.parse(dates.eo12);

            // Peak ovulation
            _storeDates['peakOvulation'] = DateTime.parse(dates.ovulationDate);
            _storeDates['no2'] = DateTime.parse(dates.no2);
            _storeDates['no3'] = DateTime.parse(dates.no3);
            _storeDates['no4'] = DateTime.parse(dates.no4);
            _storeDates['no5'] = DateTime.parse(dates.no5);
            _storeDates['no6'] = DateTime.parse(dates.no6);
            _storeDates['no7'] = DateTime.parse(dates.no7);
            _storeDates['no8'] = DateTime.parse(dates.no8);
            _storeDates['no9'] = DateTime.parse(dates.no9);
            _storeDates['no10'] = DateTime.parse(dates.no10);
            _storeDates['no11'] = DateTime.parse(dates.no11);
            _storeDates['no12'] = DateTime.parse(dates.no12);

            // Late ovulation
            _storeDates['lateOvulation'] = DateTime.parse(dates.lateOvulation);
            _storeDates['lo2'] = DateTime.parse(dates.lo2);
            _storeDates['lo3'] = DateTime.parse(dates.lo3);
            _storeDates['lo4'] = DateTime.parse(dates.lo4);
            _storeDates['lo5'] = DateTime.parse(dates.lo5);
            _storeDates['lo6'] = DateTime.parse(dates.lo6);
            _storeDates['lo7'] = DateTime.parse(dates.lo7);
            _storeDates['lo8'] = DateTime.parse(dates.lo8);
            _storeDates['lo9'] = DateTime.parse(dates.lo9);
            _storeDates['lo10'] = DateTime.parse(dates.lo10);
            _storeDates['lo11'] = DateTime.parse(dates.lo11);
            _storeDates['lo12'] = DateTime.parse(dates.lo12);

            // Start of period
            _storeDates['startOfPeriod'] = DateTime.parse(dates.periodDate);
            _storeDates['npm2'] = DateTime.parse(dates.npm2);
            _storeDates['npm3'] = DateTime.parse(dates.npm3);
            _storeDates['npm4'] = DateTime.parse(dates.npm4);
            _storeDates['npm5'] = DateTime.parse(dates.npm5);
            _storeDates['npm6'] = DateTime.parse(dates.npm6);
            _storeDates['npm7'] = DateTime.parse(dates.npm7);
            _storeDates['npm8'] = DateTime.parse(dates.npm8);
            _storeDates['npm9'] = DateTime.parse(dates.npm9);
            _storeDates['npm10'] = DateTime.parse(dates.npm10);
            _storeDates['npm11'] = DateTime.parse(dates.npm11);
            _storeDates['npm12'] = DateTime.parse(dates.npm12);

            // End of period
            _storeDates['endOfPeriod'] = DateTime.parse(dates.endOfNextPeriod);
            _storeDates['enp2'] = DateTime.parse(dates.enp2);
            _storeDates['enp3'] = DateTime.parse(dates.enp3);
            _storeDates['enp4'] = DateTime.parse(dates.enp4);
            _storeDates['enp5'] = DateTime.parse(dates.enp5);
            _storeDates['enp6'] = DateTime.parse(dates.enp6);
            _storeDates['enp7'] = DateTime.parse(dates.enp7);
            _storeDates['enp8'] = DateTime.parse(dates.enp8);
            _storeDates['enp9'] = DateTime.parse(dates.enp9);
            _storeDates['enp10'] = DateTime.parse(dates.enp10);
            _storeDates['enp11'] = DateTime.parse(dates.enp11);
            _storeDates['enp12'] = DateTime.parse(dates.enp12);

            _storeDates['periodLength'] = int.tryParse(dates.periodLength);
          });
        } else {
          _showMessage(message: 'Could not retrieve dates', color: Colors.red);
        }
      } catch (e) {
        _showMessage(message: '$e', color: Colors.red);
      }
    } else {
      // Dates already exist in shared prefs
      final earlyOvulation = await getEarlyOvulationF();
      final eo2 = await getEo2F();
      final eo3 = await getEo3F();
      final eo4 = await getEo4F();
      final eo5 = await getEo5F();
      final eo6 = await getEo6F();
      final eo7 = await getEo7F();
      final eo8 = await getEo8F();
      final eo9 = await getEo9F();
      final eo10 = await getEo10F();
      final eo11 = await getEo11F();
      final eo12 = await getEo12F();

      final peakOvulation = await getOvulationDateF();
      final no2 = await getNo2F();
      final no3 = await getNo3F();
      final no4 = await getNo4F();
      final no5 = await getNo5F();
      final no6 = await getNo6F();
      final no7 = await getNo7F();
      final no8 = await getNo8F();
      final no9 = await getNo9F();
      final no10 = await getNo10F();
      final no11 = await getNo11F();
      final no12 = await getNo12F();

      final lateOvulation = await getLateOvulationF();
      final lo2 = await getLo2F();
      final lo3 = await getLo3F();
      final lo4 = await getLo4F();
      final lo5 = await getLo5F();
      final lo6 = await getLo6F();
      final lo7 = await getLo7F();
      final lo8 = await getLo8F();
      final lo9 = await getLo9F();
      final lo10 = await getLo10F();
      final lo11 = await getLo11F();
      final lo12 = await getLo12F();

      final startOfPeriod = await getPeriodDateF();
      final npm2 = await getNpm2F();
      final npm3 = await getNpm3F();
      final npm4 = await getNpm4F();
      final npm5 = await getNpm5F();
      final npm6 = await getNpm6F();
      final npm7 = await getNpm7F();
      final npm8 = await getNpm8F();
      final npm9 = await getNpm9F();
      final npm10 = await getNpm10F();
      final npm11 = await getNpm11F();
      final npm12 = await getNpm12F();

      final endOfPeriod = await getEndOfNextPeriodF();
      final enp2 = await getEp2F();
      final enp3 = await getEp3F();
      final enp4 = await getEp4F();
      final enp5 = await getEp5F();
      final enp6 = await getEp6F();
      final enp7 = await getEp7F();
      final enp8 = await getEp8F();
      final enp9 = await getEp9F();
      final enp10 = await getEp10F();
      final enp11 = await getEp11F();
      final enp12 = await getEp12F();

      final periodLength = await getPeriodLengthF();

      setState(() {
        // Early ovulation
        _storeDates['earlyOvulation'] = DateTime.parse(earlyOvulation!);
        _storeDates['eo2'] = DateTime.parse(eo2!);
        _storeDates['eo3'] = DateTime.parse(eo3!);
        _storeDates['eo4'] = DateTime.parse(eo4!);
        _storeDates['eo5'] = DateTime.parse(eo5!);
        _storeDates['eo6'] = DateTime.parse(eo6!);
        _storeDates['eo7'] = DateTime.parse(eo7!);
        _storeDates['eo8'] = DateTime.parse(eo8!);
        _storeDates['eo9'] = DateTime.parse(eo9!);
        _storeDates['eo10'] = DateTime.parse(eo10!);
        _storeDates['eo11'] = DateTime.parse(eo11!);
        _storeDates['eo12'] = DateTime.parse(eo12!);

        // Peak ovulation
        _storeDates['peakOvulation'] = DateTime.parse(peakOvulation!);
        _storeDates['no2'] = DateTime.parse(no2!);
        _storeDates['no3'] = DateTime.parse(no3!);
        _storeDates['no4'] = DateTime.parse(no4!);
        _storeDates['no5'] = DateTime.parse(no5!);
        _storeDates['no6'] = DateTime.parse(no6!);
        _storeDates['no7'] = DateTime.parse(no7!);
        _storeDates['no8'] = DateTime.parse(no8!);
        _storeDates['no9'] = DateTime.parse(no9!);
        _storeDates['no10'] = DateTime.parse(no10!);
        _storeDates['no11'] = DateTime.parse(no11!);
        _storeDates['no12'] = DateTime.parse(no12!);

        // Late ovulation
        _storeDates['lateOvulation'] = DateTime.parse(lateOvulation!);
        _storeDates['lo2'] = DateTime.parse(lo2!);
        _storeDates['lo3'] = DateTime.parse(lo3!);
        _storeDates['lo4'] = DateTime.parse(lo4!);
        _storeDates['lo5'] = DateTime.parse(lo5!);
        _storeDates['lo6'] = DateTime.parse(lo6!);
        _storeDates['lo7'] = DateTime.parse(lo7!);
        _storeDates['lo8'] = DateTime.parse(lo8!);
        _storeDates['lo9'] = DateTime.parse(lo9!);
        _storeDates['lo10'] = DateTime.parse(lo10!);
        _storeDates['lo11'] = DateTime.parse(lo11!);
        _storeDates['lo12'] = DateTime.parse(lo12!);

        // Start of period
        _storeDates['startOfPeriod'] = DateTime.parse(startOfPeriod!);
        _storeDates['npm2'] = DateTime.parse(npm2!);
        _storeDates['npm3'] = DateTime.parse(npm3!);
        _storeDates['npm4'] = DateTime.parse(npm4!);
        _storeDates['npm5'] = DateTime.parse(npm5!);
        _storeDates['npm6'] = DateTime.parse(npm6!);
        _storeDates['npm7'] = DateTime.parse(npm7!);
        _storeDates['npm8'] = DateTime.parse(npm8!);
        _storeDates['npm9'] = DateTime.parse(npm9!);
        _storeDates['npm10'] = DateTime.parse(npm10!);
        _storeDates['npm11'] = DateTime.parse(npm11!);
        _storeDates['npm12'] = DateTime.parse(npm12!);

        // End of period
        _storeDates['endOfPeriod'] = DateTime.parse(endOfPeriod!);
        _storeDates['enp2'] = DateTime.parse(enp2!);
        _storeDates['enp3'] = DateTime.parse(enp3!);
        _storeDates['enp4'] = DateTime.parse(enp4!);
        _storeDates['enp5'] = DateTime.parse(enp5!);
        _storeDates['enp6'] = DateTime.parse(enp6!);
        _storeDates['enp7'] = DateTime.parse(enp7!);
        _storeDates['enp8'] = DateTime.parse(enp8!);
        _storeDates['enp9'] = DateTime.parse(enp9!);
        _storeDates['enp10'] = DateTime.parse(enp10!);
        _storeDates['enp11'] = DateTime.parse(enp11!);
        _storeDates['enp12'] = DateTime.parse(enp12!);

        _storeDates['periodLength'] = int.parse(periodLength!);
      });
    }
  }

  //creating dates
  Future<void> _createDates()async{
    final userId = await _getUserId();
    final date = await getDateF();
    final cycleLength = await getCycleLength();
    final periodLength = await getPeriodLength();


    try {
      await createDate(
          date: DateTime.parse(date!),
          userId: userId!,
          cycleLength: int.parse(cycleLength!),
          periodLength: int.parse(periodLength!),

          //next periods
          periodDate: _storeDates['startOfPeriod']!,
          npm2: _storeDates['npm2']!,
          npm3: _storeDates['npm3']!,
          npm4: _storeDates['npm4']!,
          npm5: _storeDates['npm5']!,
          npm6: _storeDates['npm6']!,
          npm7: _storeDates['npm7']!,
          npm8: _storeDates['npm8']!,
          npm9: _storeDates['npm9']!,
          npm10: _storeDates['npm10']!,
          npm11: _storeDates['npm11']!,
          npm12: _storeDates['npm12']!,

          //next ovulation
          ovulationDate: _storeDates['peakOvulation']!,
          no2: _storeDates['no2']!,
          no3: _storeDates['no3']!,
          no4: _storeDates['no4']!,
          no5: _storeDates['no5']!,
          no6: _storeDates['no6']!,
          no7: _storeDates['no7']!,
          no8: _storeDates['no8']!,
          no9: _storeDates['no9']!,
          no10: _storeDates['no10']!,
          no11: _storeDates['no11']!,
          no12: _storeDates['no12']!,

          //earl of ovulation
          earlyOvulation: _storeDates['earlyOvulation']!,
          eo2: _storeDates['eo2']!,
          eo3: _storeDates['eo3']!,
          eo4: _storeDates['eo4']!,
          eo5: _storeDates['eo5']!,
          eo6: _storeDates['eo6']!,
          eo7: _storeDates['eo7']!,
          eo8: _storeDates['eo8']!,
          eo9: _storeDates['eo9']!,
          eo10: _storeDates['eo10']!,
          eo11: _storeDates['eo11']!,
          eo12: _storeDates['eo12']!,

          //late ovulation
          lateOvulation: _storeDates['lateOvulation']!,
          lo2: _storeDates['lo2']!,
          lo3: _storeDates['lo3']!,
          lo4: _storeDates['lo4']!,
          lo5: _storeDates['lo5']!,
          lo6: _storeDates['lo6']!,
          lo7: _storeDates['lo7']!,
          lo8: _storeDates['lo8']!,
          lo9: _storeDates['lo9']!,
          lo10: _storeDates['lo10']!,
          lo11: _storeDates['lo11']!,
          lo12: _storeDates['lo12']!,

          //end of next period
          endOfPeriod: _storeDates['endOfPeriod']!,
          enp2: _storeDates['enp2']!,
          enp3: _storeDates['enp3']!,
          enp4: _storeDates['enp4']!,
          enp5: _storeDates['enp5']!,
          enp6: _storeDates['enp6']!,
          enp7: _storeDates['enp7']!,
          enp8: _storeDates['enp8']!,
          enp9: _storeDates['enp9']!,
          enp10: _storeDates['enp10']!,
          enp11: _storeDates['enp11']!,
          enp12: _storeDates['enp12']!
      );
      _showMessage(
          message: 'Access to your partner removed', color: Colors.green);
    } catch (e) {
      _showMessage(message: '$e', color: Colors.red);
    }
  }
}