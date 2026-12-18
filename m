Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596910;
	b=uarHQor2VSnpDmrcn40zft4m4OBoTVBFRHqo9Tx6hHi6ObxdkSDHszByThZ/n8zot9n2
	 HXgLU4AAaX982pRntFkOIgXS3bxrk2j3sm2ZV5zwn4dATjgDzNDhc10ATrmvkeFGUp2dI
	 33VBPD4yAfy0KOOAnIFfylADiWePCjk6aBToLMykv99xq/4poEVWQWaNWjeKC37LoocxP
	 REcYVMsqN24TvnL9n1VLWm7dLakmhs29SKJD1TZ68sSwRozO5v7r5pXYioGLcLnow8aAm
	 XW32XLpmwvIA4ZficdjNsvxxjNEmI0TkJWAoP6kyxvoNrWxmnX0/Z50hvgNRgADM5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596910;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=0bXbX/WeNV7QcGCbxmNSi5w14xo38uih8HnheMY6VaE=;
	b=dbX0D7S8/dMG+wzirf1zNbILlFwVGcYkbd5BpUzZI+1ag18TW5ofPWl4NPIJyF7Fqk5j
	 ylPI2oRDOAWHxz/Bp3Sy34SWfZOBsi1SHqp50AefbxtpD5NFZQNhEMV/L9ZwZIhZ2BGlF
	 IuRVBoQ2+6e9BGVYPFZMKEsS3zy4LBPm7+qef+GFatGopmoHy0/F9A66+kJVnW4H1imro
	 wZXtyU4vhFsSr/KycPL+mCGe/GQtDCpmbVAldQJjgIMrVKk2Uasxb51cGb0dsht5rO1g5
	 NXDcvCXxJ0OfYj0ApKYhHZGTIZ/e+CnvRYgou2CMBffU4v/1Q+H/scdkG2ZeYUpAXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 395E3606A686;
	Fri, 18 Dec 2026 12:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395E3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxS_DoJiVrJ_cpAA--.49394S3;
	Fri, 18 Dec 2026 20:28:24 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxlMzhJiVrEMg+AA--.30559S5;
	Fri, 18 Dec 2026 20:28:22 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Shuah Khan <shuah@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 3/4] selftests: vDSO: vdso_test_correctness: Include linux/types.h
Date: Fri, 18 Dec 2026 20:28:16 +0800
Message-ID: <20261218122817.1652-4-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxlMzhJiVrEMg+AA--.30559S5
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWrtr4DWw1DuF1DXr47WF17urX_yoW8JF15pa
	1kCFyfKFsrZ3WxtwsF9a9Fqr47twnrJw48JrWUWrW3Ar1rt3WkJrs5uanFqF1Ikw4vvwnI
	93yxKr4Y9ws8JabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcCD7UUUUU

vdso_test_correctness.c uses __kernel_time_t and __kernel_old_time_t,
which are defined in <linux/types.h> (via asm-generic/posix_types.h).

On glibc-based systems, <linux/types.h> is pulled in transitively by
other system headers, masking the missing include. However, on musl
libc (such as Alpine Linux), building fails with:

  vdso_test_correctness.c:58:27: error: unknown type name '__kernel_time_t'
  vdso_test_correctness.c:167:15: error: unknown type name '__kernel_old_time_t'

Explicitly include <linux/types.h> to fix compilation on musl libc.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 tools/testing/selftests/vDSO/vdso_test_correctness.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/vDSO/vdso_test_correctness.c b/tools/testing/selftests/vDSO/vdso_test_correctness.c
index 5c5a07dd1128..952ff5784a0b 100644
--- a/tools/testing/selftests/vDSO/vdso_test_correctness.c
+++ b/tools/testing/selftests/vDSO/vdso_test_correctness.c
@@ -18,6 +18,7 @@
 #include <sched.h>
 #include <stdbool.h>
 #include <limits.h>
+#include <linux/types.h>
 
 #include "parse_vdso.h"
 #include "vdso_config.h"
-- 
2.42.0

