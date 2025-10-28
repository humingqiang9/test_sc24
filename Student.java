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
    
    // 获取姓名
    public String getName() {
        return name;
    }
    
    // 设置姓名
    public void setName(String name) {
        this.name = name;
    }
    
    // 获取年龄
    public int getAge() {
        return age;
    }
    
    // 设置年龄
    public void setAge(int age) {
        if (age > 0 && age < 150) { // 年龄验证
            this.age = age;
        } else {
            System.out.println("Invalid age: " + age);
        }
    }
    
    // 获取学号
    public String getStudentId() {
        return studentId;
    }
    
    // 设置学号
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    // 获取专业
    public String getMajor() {
        return major;
    }
    
    // 设置专业
    public void setMajor(String major) {
        this.major = major;
    }
    
    // 获取GPA
    public double getGpa() {
        return gpa;
    }
    
    // 设置GPA
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA验证
            this.gpa = gpa;
        } else {
            System.out.println("Invalid GPA: " + gpa + " (should be between 0.0 and 4.0)");
        }
    }
    
    // 显示学生信息
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Student ID: " + studentId);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
    }
    
    // 检查是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }
    
    // 更新GPA
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA updated successfully to: " + newGpa);
        } else {
            System.out.println("Invalid GPA value: " + newGpa);
        }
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
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "S001", "计算机科学", 3.7);
        Student student2 = new Student("李四", 19, "S002", "数学", 3.2);
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println();
        student2.displayInfo();
        
        // 测试优秀学生判断
        System.out.println("\n" + student1.getName() + " is excellent student: " + student1.isExcellentStudent());
        System.out.println(student2.getName() + " is excellent student: " + student2.isExcellentStudent());
        
        // 更新GPA
        student2.updateGpa(3.8);
        System.out.println("\nAfter updating GPA:");
        student2.displayInfo();
        
        // 测试toString方法
        System.out.println("\nStudent1 toString: " + student1.toString());
    }
}