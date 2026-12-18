Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596909;
	b=Jh7TKj+NOQRteac3ABcPH8YPH2YUm3i3pJPaS74UUEUUlREupsXhQwW60YcGa2+9adNW
	 5GRwRsXwk2HLU4j00In0QslYKRf8SvfuBwZkukwglMp6hRcAgRQObalAONlkMmZy33gY4
	 U7fEvby0/qCj+Lm82QJLOTlsyp5GoFgSM48vjqgw7lI0jpIiwNjtC6P+kyEuRIIEYZ+ST
	 zOV0VLhol1uDmSOx64mql9YI9qQL6k33iy9HtvX3PlBU0ff4Eii8B+arFvPSooMSlZAci
	 zeWSMxr3SQGyE0mbDC91gXP9lUOf4vt4+c2DnEnME4ynXGSBuTUAL48AZuJ8117/OMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596909;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=iag8yxzU7KHQAfqPkXkNqD7EGXkR8e7Jr9wfSlaxt34=;
	b=HYYZmXzugF43yPX2ey0TAK1So2IW5GgLhrYq4wxjncpuwNXafoWP1KDKx2o4RBTFzobe
	 ZI2yPd3AhkpZ5nqy6yoK7ulyVvkt49HBBYSTlr7tvRN3WsjDOHKtW27co6C6W5wmx5WyU
	 89xrs793UtddqSJda37RRb0Gk8DJ+5WB8KysMI8KYtvOvuuD5Q4jxtWuLXh1BYljBHq2g
	 xQW7A3kA6yqV9dwsjo8AO/z/lwTrOOK2uM8ETZKV7eg9wK0DTJiPurqvs080XpO8adeAT
	 72stnSeShy8FwLcsYvNj2ZJ/HMIlKVBYZXvtiFGDm+Z/Q4uU53w90wWB4yRDcINIBjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4976606A6B7;
	Fri, 18 Dec 2026 12:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4976606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxTNDpJiVrK_cpAA--.9055S3;
	Fri, 18 Dec 2026 20:28:25 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxlMzhJiVrEMg+AA--.30559S6;
	Fri, 18 Dec 2026 20:28:24 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Shuah Khan <shuah@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 4/4] selftests: vDSO: vdso_test_getrandom: Fix undeclared identifier
Date: Fri, 18 Dec 2026 20:28:17 +0800
Message-ID: <20261218122817.1652-5-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261218122817.1652-1-yangtiezhu@loongson.cn>
References: <20261218122817.1652-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxlMzhJiVrEMg+AA--.30559S6
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7Zr43uF18Ww45Ww48Wr1fXwc_yoW8ZFW3pr
	ZrGa40gF40ya43J342y3yDXrWrWr93GFW7J345JrZ7AFnrJr17trsFyFyUGFW8ArWvvrn5
	Cwn2kryF9r45J3gCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcHUqUUUUU

While _SC_NPROCESSORS_ONLN is widely supported across C libraries,
_SC_LEVEL1_DCACHE_LINESIZE is a non-standard glibc extension and is
not defined by musl libc. Building vdso_test_getrandom on musl-based
distributions (such as Alpine Linux) fails with:

  vdso_test_getrandom.c:65:56: error: use of undeclared identifier '_SC_LEVEL1_DCACHE_LINESIZE'

Wrap the L1 data cache line size query in a get_cache_line_size()
helper function that checks #ifdef _SC_LEVEL1_DCACHE_LINESIZE and
falls back to 1 when the macro is unavailable or when sysconf()
returns a non-positive value.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 tools/testing/selftests/vDSO/vdso_test_getrandom.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/vDSO/vdso_test_getrandom.c b/tools/testing/selftests/vDSO/vdso_test_getrandom.c
index ef402001e898..311a9baa16d2 100644
--- a/tools/testing/selftests/vDSO/vdso_test_getrandom.c
+++ b/tools/testing/selftests/vDSO/vdso_test_getrandom.c
@@ -53,6 +53,17 @@ static struct {
 	.lock = PTHREAD_MUTEX_INITIALIZER
 };
 
+static inline size_t get_cache_line_size(void)
+{
+#ifdef _SC_LEVEL1_DCACHE_LINESIZE
+	long line_size = sysconf(_SC_LEVEL1_DCACHE_LINESIZE);
+
+	return line_size > 0 ? line_size : 1;
+#else
+	return 1;
+#endif
+}
+
 static void *vgetrandom_get_state(void)
 {
 	void *state = NULL;
@@ -62,7 +73,7 @@ static void *vgetrandom_get_state(void)
 		size_t page_size = getpagesize();
 		size_t new_cap;
 		size_t alloc_size, num = sysconf(_SC_NPROCESSORS_ONLN); /* Just a decent heuristic. */
-		size_t state_size_aligned, cache_line_size = sysconf(_SC_LEVEL1_DCACHE_LINESIZE) ?: 1;
+		size_t state_size_aligned, cache_line_size = get_cache_line_size();
 		void *new_block, *new_states;
 
 		state_size_aligned = (vgrnd.params.size_of_opaque_state + cache_line_size - 1) & (~(cache_line_size - 1));
-- 
2.42.0

