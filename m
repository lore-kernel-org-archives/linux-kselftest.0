Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550788;
	b=WPN23D6irPB+sue9jeCoLVijdbgkjpKP+z0eJXJjc9WYqzGvRpOUL6CI8Dg993x7d67T
	 zvX+F3Ler+Sw4WKIuVJEhoogG+aCkgh+nKYDItjrSarZXKYQiecEnZivhc/y/b2EQRO3d
	 Koyd3/L2ZiaQwqOPBWzTsLFBRyA5S26/vIwVaEr8yashV/pe4yxXNf6jY2tGMOEzsJI1m
	 urmGfls3gFT/5ow7tP/6OvDfq6mETTdl6BV4LtDHavfa3ysq7nNvnwZ0NZL7z706iJYEl
	 WtPeDwjDV3fCvYIp1b9N57xxyyjp9LE0Zy4Je+aAJFpKUlYWlwFQPpvOe84CmWVDd4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550788;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=O2O65rRQHFsyTpervtZ8r1ueEOp9grnWCY+br+bWx9s=;
	b=nST3JKXgzm8ZmAKb7tl0EEIg3Z1CmbXb0/w7cCjMD356bzH5Wbt64UiVAYd9+O63MKvx
	 1Y9ecMvR8RH2kRj5pLfxgyMSlxxK55lTUFZ9KeAxZBp6Fdx7PFqT+GovlPxjTSACqwYfC
	 4mUjkpeyuZjHyO+b5PWfkILf+aLoayhNQIlD277Vv7efXOWCc3ieSMnBOlLeXz6ZWOJuk
	 RrmBQScmJu0vCofDt/x1EUxyh/DrVsLZ09KMaOkCxW92NdImTNAq1w2dFJRFFFOJuPRZN
	 54I/PDwEPu/8ZPuLtyIVWh9xQpFif8klnNJU067R7sv8YYSB1FK53HVoBThddW0chNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9599F606A681
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 09:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9599F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cca1f552f15a11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1e3ea441-0c41-49dc-871e-7fc997dc01b1,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:1e3ea441-0c41-49dc-871e-7fc997dc01b1,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:be69af882d00a17b317aca615d1e06c9,BulkI
	D:2612061752531DLBFIAL,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|865
	|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cca1f552f15a11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 542300145; Sun, 06 Dec 2026 17:52:50 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 2/2] selftests/damon/damos_apply_interval: handle early access_memory exit
Date: Sun,  6 Dec 2026 17:52:26 +0800
Message-ID: <20261206095226.310682-3-lienze@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206095226.310682-1-lienze@kylinos.cn>
References: <20261206095226.310682-1-lienze@kylinos.cn>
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

If access_memory exits before the first update_schemes_stats(), the
schemes' stats stay None and reading nr_tried at the end crashes with:

    AttributeError: 'NoneType' object has no attribute 'nr_tried'

Check for that and fail with the child's return code instead.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/damos_apply_interval.py | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tools/testing/selftests/damon/damos_apply_interval.py
index 0ad110be0fb9..127253f29c9f 100755
--- a/tools/testing/selftests/damon/damos_apply_interval.py
+++ b/tools/testing/selftests/damon/damos_apply_interval.py
@@ -49,6 +49,12 @@ def main():
             print('stats update failed: %s' % err)
             exit(1)
     schemes = kdamonds.kdamonds[0].contexts[0].schemes
+    if schemes[0].stats is None:
+        print('access_memory terminated early: %d' % proc.returncode)
+        err = kdamonds.kdamonds[0].stop()
+        if err is not None:
+            print('kdamond stop failed: %s' % err)
+        exit(1)
     nr_tried_stats = [s.stats.nr_tried for s in schemes]
     if nr_tried_stats[0] == 0 or nr_tried_stats[1] == 0:
         print('scheme(s) are not tried')
-- 
2.53.0

