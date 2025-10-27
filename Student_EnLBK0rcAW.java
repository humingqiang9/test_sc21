public class Student {
    // 学生信息属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // 默认构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0) {  // 年龄必须大于0
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {  // GPA应在0.0到4.0之间
            this.gpa = gpa;
        }
    }
    
    // 业务方法
    public String getStudentInfo() {
        return "学生姓名: " + name + 
               ", 年龄: " + age + 
               ", 学号: " + studentId + 
               ", 专业: " + major + 
               ", GPA: " + gpa;
    }
    
    public boolean isExcellentStudent() {
        return gpa >= 3.5;  // GPA大于等于3.5为优秀学生
    }
    
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A+";
        } else if (gpa >= 3.3) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.3) {
            return "C+";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "F";
        }
    }
    
    public void displayStudent() {
        System.out.println(getStudentInfo());
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "2021001", "计算机科学", 3.8);
        Student student2 = new Student("李四", 19, "2021002", "数学", 3.2);
        
        // 显示学生信息
        student1.displayStudent();
        System.out.println("等级: " + student1.getGradeLevel());
        System.out.println("是否优秀学生: " + student1.isExcellentStudent());
        
        System.out.println();
        
        student2.displayStudent();
        System.out.println("等级: " + student2.getGradeLevel());
        System.out.println("是否优秀学生: " + student2.isExcellentStudent());
        
        // 测试getter和setter方法
        student2.setGpa(3.9);
        System.out.println("\n修改后学生2的GPA: " + student2.getGpa());
        System.out.println("修改后学生2是否优秀学生: " + student2.isExcellentStudent());
    }
}