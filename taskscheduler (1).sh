echo "*************************WELCOME TO TASK SCHEDULER******************************"

ADD_FILE="add.txt"
USER="user_info.txt"

register()
{
  echo '  '
  echo "*************************REGISTER******************************"
  echo "Please enter your name: "
  read name
  echo "Please set your password: "
  read -s password
  echo "Please enter your email: "	
  read email
  echo "Please enter your date of birth[DD/MM/YYYY]: "
  read dob
  echo "Please enter your mobile number: "
  read num
  echo "$name|$password|$email|$num">>"$USER"
  echo "Registration successful!"
  echo "Your username is $name"
  echo '  '
}
register

login_user()
{
  echo "*************************LOGIN******************************"
  read -p "Please enter username: " u
  read -sp "Please enter password: " p
  echo '  '

  if [ "$u" == "$name" ] && [ "$p" == "$password" ];
   then
       echo "Login Successful!"
       echo ' '
       while true;
        do
          menu
          read choice
          case $choice in
            1)add_task;;
            2)update_task;;
            3)view_all_task;; 
	    4)task_completed;;
	    5)delete_task;;
	    6)search_task;;
	    7)task_statistics;;
    	    8)time_comparison;;
	    9)helpp;;
            0) exit 0;;
            *) echo "Invalid choice.Please try again.";; 
          esac
       done
  else
       echo '  '
       echo "Incorrect username and password.Please try again."
       echo ' '
  fi
}

menu(){
 echo "Task Scheduling System"
 echo "1) Add task"
 echo "2) Update task"
 echo "3) View all task"
 echo "4) Mark task as completed"
 echo "5) Delete task"
 echo "6) Search task"
 echo "7) Task statistics"
 echo "8) Time comparison"
 echo "9) Help"
 echo "0) Exit"
 echo '   '
 echo "Please enter your choice: "
}

add_task(){
  echo "*************************ADD TASK******************************"
  echo "Please enter task: "
  read task
  echo "Please enter discription: "
  read desc
  echo "Please enter start time for system: "
  read start
  echo "Please enter end time for system:" 
  read end
 if [ -s add.txt ]; then
   echo "$task|$desc|$start|$end">>"$ADD_FILE"
   echo "Task added successfully."
   echo ' '
 else
   echo "Task is not added successfully."
   echo ' '
 fi
}

task_statistics(){
 total_task=$(wc -l < add.txt)
 completed_task=$(grep -c "|Completed" add.txt)
 pending_task=$(($total_task - $completed_task))
 echo "Total tasks= $total_task"
 echo "Completed tasks= $completed_task"
 echo "Pending tasks= $pending_task"
 echo ' '
}

update_task(){
   echo "*************************UPDATE TASK******************************"
   view_all_task
   echo "Please enter task to update: "
   read old_task
   echo "Please enter new task: "
   read new_task
   echo "Please enter new task description: "
   read description
   echo "Please enter new start time: "
   read new_start
   echo "Please enter new end time: "
   read new_end
   if [ -s add.txt ]; then 
     sed -i "s/$old_task.*/$new_task|$description|$new_start|$new_end/" "$ADD_FILE"
     echo "Task updated successfully!"
     echo ' '
   else
     echo "Task is not updated successfully"
     echo '  '
   fi
}

search_task(){
 echo "*************************SEARCH TASK******************************"
 echo "Please enter task to search: "
 read search
 if grep -q "$search" add.txt ; then
  echo "Searched task"
  grep "$search" add.txt
  echo ' '
 else
  echo "No Searched task found"
  echo '  '
 fi
}

view_all_task(){
if [ -s add.txt ]; then
 echo "*************************VIEW TASK******************************"
 cat "$ADD_FILE"
 echo  '  '
else
 echo "No tasks found"
 echo  '  '
fi
}

delete_task(){
echo "*************************DELETE TASK******************************"
 if [ -s add.txt ]; then
  view_all_task
  echo "Please enter line number of the task to delete: "
  read delete
  sed -i "${delete}d" add.txt
  echo "Task deleted successfully!"
  echo '  '
 else
  echo "No tasks found"
  echo '  '
 fi
}

task_completed(){
 echo "*************************MARK TASK AS COMPLETED******************************"
 echo "Please enter task name to mark as completed: "
 read complete
 if grep -q "$complete" add.txt; then
  sed -i "s/$complete.*/&|Completed/" add.txt
  echo "Task marked as completed!"
  echo  '  '
 else
  echo "Task not found."
  echo '  '
 fi
}

time_comparison(){
 echo "Please enter file name: "
 read file_name
 if [ ! -f "$file_name" ];then
  echo "File does not exist"
  echo '  '
 else
  echo "Please enter the time(HH:MM:SS): "
  read user_time
  system_time=$(date +"%HH:%MM")
  if [ "$user_time==$system_time" ]; then
   last_line=$(tail -n 1 "$file_name")
   echo "Last line of $file_name:$last_line"
   echo ' '
  fi
 fi
}

helpp(){
echo "Task scheduler help"
echo "This script allows you to manage tasks efficiently"
echo "Options are:"
echo "-Add task: Add a new task to the list."
echo "-Update task: Modify an existing task."
echo "-View task: Show all task."
echo "-Mark task as completed: Change the task as completed."
echo "-Delete task: Delete a task from list."
echo "-Search task: Search for a specific task by its name."
echo "-Task statistics: Display statistics about tasks."
echo "-File comparison: Compare system time and user time."
echo "-Help:Display the help information"
echo "-Exit:Terminate the program."
echo '  '
}

login_user
