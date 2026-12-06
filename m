Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550787;
	b=ZTtk41GD7WGFsfNU5LLivaxjGu4rqujn92qq3/1RaTDhwqxeZ7Xpt56lxUTPUIQcMBWP
	 CteGN29uh/I394stKk0LzFQI7rfs5TqdomGLLmhs/0UBm7ryIvAdHFiC30RqXDUOwdz7d
	 QGWASSVM5PN6vhLU3ihnszbuEdum0k42gMnerzCyCH07B+pkiR9LwolkBSQwl8wBPsneT
	 vm4GzDpOICeZdNQ3oBaadrP0oilu/YL+uMoVyzhvEhSnK5R8JiSISE4rnZkTwUb2htRI1
	 2LaOuGZewoGl+mIBBBSvBuAG9ZVUufHiyntMW8nVy4IWEe3PnGSvBydyGa1tkMILxlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550787;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=TtTNO84nl3J/IErs5Fyx/PmoWeGQEqjia1RhdHKv8e4=;
	b=da/WVNrKh+D4ajENRQ3SoJGnfU9mELAJOLbr+dSk+FD8Q/9JeCB1KzkSbcXB6tQcKeeK
	 D5zS5vhRV5gRZ3ZUHNobzQj6+Zp+c14P00v0oGoC7U50mofnMBV7Ph4od6i+RdcKFyjsR
	 MOO7/je6ftDIW3JYDqMynfIe8OAGnV63HKLKcR5JvHhk+Z8ypvi7qeG2+c9UmELqmW4lM
	 xKcEDxQetrnpComdi3v14BGVAxcBDP1Ws2iDOf78iNmMYpOkJ1llsQlQxHk/vlCTj/zc4
	 vUtii2a0BB8kfpTDKHn3jhXDldOu7yCNAZtRhkMD39WhdwL5VksrvLZHMn/UP558gng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC47606A33D
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 09:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC47606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cc6694c6f15a11f19a56ed5b684f684d-20261206
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5a8e843c-a859-4544-b9fe-c4c066e2ea8e,IP:20,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:20
X-CID-INFO: VERSION:1.3.19,REQID:5a8e843c-a859-4544-b9fe-c4c066e2ea8e,IP:20,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:20
X-CID-META: VersionHash:7db8b62,CLOUDID:dd923258775de50d08954d418a916dca,BulkI
	D:261206175253KYEIW6YW,BulkQuantity:0,SF:17|19|66|78|81|82|102|127|153|865
	|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil
	,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:
	0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cc6694c6f15a11f19a56ed5b684f684d-20261206
X-User: lienze@kylinos.cn
Received: from ubuntu [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 989334255; Sun, 06 Dec 2026 17:52:50 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 1/2] selftests/damon/wss_estimation: handle early access_memory exit
Date: Sun,  6 Dec 2026 17:52:25 +0800
Message-ID: <20261206095226.310682-2-lienze@kylinos.cn>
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

If access_memory exits immediately, wss_collected is empty and the
percentile check at the end crashes with:

    IndexError: list index out of range

Check proc.poll() after the loop and fail with the child's return code
instead.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
index 36e7ae5f826d..4d81d4245b0c 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_wss_estimation.py
@@ -39,6 +39,14 @@ def pass_wss_estimation(sz_region):
 
         wss_collected.append(
                 kdamonds.kdamonds[0].contexts[0].schemes[0].tried_bytes)
+
+    if proc.poll() is not None:
+        print('access_memory terminated early: %d' % proc.returncode)
+        err = kdamonds.kdamonds[0].stop()
+        if err is not None:
+            print('kdamond stop failed: %s' % err)
+        exit(1)
+
     proc.terminate()
     err = kdamonds.stop()
     if err is not None:
-- 
2.53.0

