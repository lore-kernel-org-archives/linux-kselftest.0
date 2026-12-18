Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596906;
	b=HC50sPuYpGCbT5ruJ9qpIXNGvD8DHqjj0VLU1Vxev4Ngxnx7V0xSRPm1NpZiGGOpmz7w
	 N8r3j7aBOm23DTlN4yazsPYbHc/JgIIjcPPpo4f2n/Sdco4qjL44IZNMJQ5rDPJ5wuVOM
	 3jENTG0qlTx+H1gKjlgBHx0rMiXYeFh6QOpvOqnLJKxUUEtWik8sgqMiS/Vbo3As5Q564
	 4bdqGBFRoRukHvv4ZZD2zuJpuzAPdU+kpn7ONq3m2ycdfZSBOaw0Ur52YH5koQsgIhkEs
	 VZUc2hKdMztWs/aHkFzKt1qW90R59xiMUShTHvkbUsA1HaSR0jeoIKaW/KtYa8IL+bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596906;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=xF9HAI8MzVDvBvvsNtoyC0Vc8MzSQzCYJ/RVk80sShs=;
	b=Se4+e4G1pO7mhD9zMkaTWt6+Qxbix95uNIh/Zdlq6gO3KMJSG9j/t67NJP/WzF9Z3e+Y
	 QklTfBnlTlkmncbRZaKUxL+E6OExcMjamg99uDtpHYxkxPYA1AogLojbcfUXbT3XBa2gb
	 1VnJgSrwDMJkwZdCyXw4kRSneUEmvNPUP4ntKIiwpIF/+pAwBUWat2a/Ko718iqIPGnNw
	 mQ+BSNXixqR2L4T17kMnzKCpMANODNpST+X+GhwhddYgxpNIjfdCtUqZwx9KwMrzvv2V1
	 amavsZVRZKaxA4p+oAFOXs0LbJ+n3dban4P1Zyu3VLm7Y0MJVpeTOvlqBv0XktIwi+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DB84606A32E;
	Fri, 18 Dec 2026 12:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB84606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxS_DkJiVrHPcpAA--.49393S3;
	Fri, 18 Dec 2026 20:28:20 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxlMzhJiVrEMg+AA--.30559S2;
	Fri, 18 Dec 2026 20:28:19 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Shuah Khan <shuah@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/4] selftests: Fix building and running vDSO selftests with LLVM
Date: Fri, 18 Dec 2026 20:28:13 +0800
Message-ID: <20261218122817.1652-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxlMzhJiVrEMg+AA--.30559S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj9xXoW7Wr4xAw18KF1kCr13uFWrCrX_yoWftrXE9r
	W0vrykJrsxuF1UZa4aq398WrZrAan29r47KF1UWa13tr4UXF4UG3Z7uryqkFWxuw45J3sa
	vr4kJrySkw1jqosvyTuYvTs0mTUanT9S1TB71UUUUUUqnTZGkaVYY2UrUUUUj1kv1TuYvT
	s0mT0YCTnIWjqI5I8CrVACY4xI64kE6c02F40Ex7xfYxn0WfASr-VFAUDa7-sFnT9fnUUI
	cSsGvfJTRUUUb28YFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20x
	vaj40_Wr0E3s1l1IIY67AEw4v_Jrv_JF1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j0FALUUUUU=

This series is based on 7.4-rc7, fix several build and runtime
issues encountered when building and running the vDSO selftests
with LLVM=1 on musl-based distributions (tested on Alpine Linux
x86_64) as well as missing LoongArch LLVM target support.

With this series, 
`make -C tools/testing/selftests/vDSO run_tests LLVM=1` compiles
cleanly and passes on Alpine Linux x86_64.

Tiezhu Yang (4):
  selftests: lib.mk: Add CLANG_TARGET_FLAGS_loongarch mapping
  selftests: lib.mk: Keep host target triple for native builds
  selftests: vDSO: vdso_test_correctness: Include linux/types.h
  selftests: vDSO: vdso_test_getrandom: Fix undeclared identifier

 tools/testing/selftests/lib.mk                     | 14 +++++++++++++-
 .../testing/selftests/vDSO/vdso_test_correctness.c |  1 +
 tools/testing/selftests/vDSO/vdso_test_getrandom.c | 13 ++++++++++++-
 3 files changed, 26 insertions(+), 2 deletions(-)

-- 
2.42.0

