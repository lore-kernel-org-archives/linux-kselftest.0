Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064325;
	b=oyV/BaYr88KEvRe1qRTq0KABHqb806tBYLZ35W8XFNwiG3jtPCjH4BAIITMtqhi3RxoV
	 5PFuQW4D0r2hnMzjO3Ec+sAVENKe607CpEPx76KcpULkC4DlGvYpc7k5ASwdkMF8T+DcO
	 q+zrnu4iIzOgEfoeki4bWbytTujYueNDpaaCHCiA1Ap3wDRC94q2sxROCgO1U2VaM/Nrl
	 gJBq8mmTcBumVPnmsSflNMmHXOu1/aOiJ8hZsGomqkp3ieZOOmGQE6cCs9VSCDYqflyEF
	 nHrxSTFtduHIr4otr7XGJOEYOg8kckhQvDisCqmgT+9mJhSdNPEALlxbtfcTABTFIGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064325;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=97JeVbijmAxq+5ox1rMkdsfXC1S7vFTJMpNdT2GcYcw=;
	b=YVGYP4d4a2KbC8cFVuZiBeh1G8fL0VYETkVOZSIF3nMPbOzJuXtVTDMz6pRId09IeZ8q
	 80GJxvhH7AG757jk5BLOvObtpVIPlTyXTVzX9cNg8+RecyrL4yeeILLAUqOnT6MKar+VW
	 mud0VXvsq8kzVRQw07/eDcxMhh1su7o37BA/p7UyJzcxS3CVqWS5dFhhg3o1LjSnLwEyO
	 OEUSs7JjKLhaxbH4y6mN/PPLPrE6qB00ds83qfkZK8p8KSpcM3fHPUG6nxV6R6+rtuzIt
	 iROZaYoEEPIdaPVYbe9sV8hZb+hA93FPwHsZt1gq55zl0CbSzpMg1gXVU2LKdOWzQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D903C606A32C
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 08:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D903C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 77ffb254f60611f19a56ed5b684f684d-20261212
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:0d31addf-ffca-4d71-a8ba-6e5817b124a4,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:0d31addf-ffca-4d71-a8ba-6e5817b124a4,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:a90ca2515d3c8847eebe9f77a6ff083e,BulkI
	D:261212163150LZBBUUTL,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|136|153
	|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,File:nil,RT:nil
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 77ffb254f60611f19a56ed5b684f684d-20261212
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 50556735; Sat, 12 Dec 2026 16:31:46 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 1/2] selftests/damon/_damon_sysfs: support 32-bit systems for size range
Date: Sat, 12 Dec 2026 16:31:25 +0800
Message-ID: <20261212083126.596414-2-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212083126.596414-1-lienze@kylinos.cn>
References: <20261212083126.596414-1-lienze@kylinos.cn>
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

The default maximum size of the DAMOS access pattern is 2**64 - 1.
DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
it with -ERANGE on 32-bit systems and a default Damos() cannot start a
kdamond.

Set the default to 2**native_bit_width - 1 instead.  This keeps the old
behavior on 64-bit systems and lets the tests run on 32-bit systems.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/_damon_sysfs.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testing/selftests/damon/_damon_sysfs.py
index e7095c336524..ed31438e515c 100644
--- a/tools/testing/selftests/damon/_damon_sysfs.py
+++ b/tools/testing/selftests/damon/_damon_sysfs.py
@@ -1,8 +1,10 @@
 # SPDX-License-Identifier: GPL-2.0
 
 import os
+import struct
 
 ksft_skip=4
+native_bit_width = struct.calcsize("P") * 8
 
 sysfs_root = None
 with open('/proc/mounts', 'r') as f:
@@ -50,7 +52,7 @@ class DamosAccessPattern:
         self.age = age
 
         if self.size is None:
-            self.size = [0, 2**64 - 1]
+            self.size = [0, 2**native_bit_width - 1]
         if self.nr_accesses is None:
             self.nr_accesses = [0, 2**32 - 1]
         if self.age is None:
-- 
2.53.0

