import requests
import random
import string
import os

def get_network_data_and_save(url):
    """
    异步函数：获取网络数据并保存到随机命名的.dart文件中
    :param url: 要获取数据的网络地址
    :return: 生成的文件路径
    """
    try:
        print(f'正在从 {url} 获取数据...')
        
        # 发送HTTP GET请求
        response = requests.get(url)
        
        if response.status_code == 200:
            # 请求成功，获取响应数据
            data = response.text
            print(f'成功获取数据，长度: {len(data)} 字符')
            
            # 生成随机文件名
            random_file_name = _generate_random_file_name()
            file_path = f'/workspace/{random_file_name}.dart'
            
            # 将数据写入文件
            with open(file_path, 'w', encoding='utf-8') as file:
                file.write(data)
            
            print(f'数据已保存到: {file_path}')
            return file_path
        else:
            raise Exception(f'请求失败，状态码: {response.status_code}')
    except Exception as e:
        print(f'错误: {e}')
        raise

def _generate_random_file_name():
    """
    生成随机文件名
    """
    chars = string.ascii_letters + string.digits
    random_string = ''.join(random.choice(chars) for _ in range(8))
    return f'data_{random_string}'

def main():
    """
    主函数，用于测试
    """
    try:
        # 示例：获取一个公开API的数据
        url = 'https://jsonplaceholder.typicode.com/posts/1'
        saved_file_path = get_network_data_and_save(url)
        print(f'文件已成功创建: {saved_file_path}')
    except Exception as e:
        print(f'执行过程中发生错误: {e}')

if __name__ == "__main__":
    main()