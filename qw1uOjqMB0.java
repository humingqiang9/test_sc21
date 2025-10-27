public class Student {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 无参构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // 有参构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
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
        if (age > 0) { // 年龄必须大于0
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
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA通常在0.0-4.0之间
            this.gpa = gpa;
        }
    }

    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }

    // 计算成绩等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A (优秀)";
        } else if (gpa >= 3.0) {
            return "B (良好)";
        } else if (gpa >= 2.0) {
            return "C (中等)";
        } else if (gpa >= 1.0) {
            return "D (及格)";
        } else {
            return "F (不及格)";
        }
    }

    // 判断是否为优秀学生的方法
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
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
        Student student1 = new Student("张三", 20, "2023001", "计算机科学", 3.8);
        Student student2 = new Student();

        // 显示学生1的信息
        student1.displayInfo();
        System.out.println("成绩等级: " + student1.getGradeLevel());
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println();

        // 设置学生2的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2023002");
        student2.setMajor("数学");
        student2.setGpa(3.2);

        // 显示学生2的信息
        student2.displayInfo();
        System.out.println("成绩等级: " + student2.getGradeLevel());
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
        System.out.println();

        // 测试toString方法
        System.out.println("使用toString方法: " + student1.toString());
    }
}