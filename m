Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236182;
	b=D95AA+nloF17dHKUd4LNgsze0ZhwxcHS/jFXdPGT6WEAiVWnRHZKCRWYnzM/UbLmnz2t
	 ag5nSb1nTJog94TYaubrBkk5ITTJqtp1nljLpdKVycNnnaZ3grCnk/9v0a+pvoo/MV7KH
	 FR+VFj0ssCLJp92yX1/kXmkVygU6m6bMfY3fMngXS5lh3Vmp3DE96HMhDHGtQ7q+YQZHZ
	 2sAkT7sq7ExCdZG+8vEV1J8xHZC6+vNDycThh2rS8zzgzwILikrLl6tziJLR0jRaz/rGs
	 MXRYfaPKmFGE18OTQ9OZ5yPEznQtFcBJy+LQqcF38zY1Ftvn9433R2bOZ4k/wi7hkkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236182;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wpdq8ra0SrvKwfE+fxl5p3UHgr2qa8HQiYlYhBXnyhM=;
	b=A4ossTkrGCVicd3E+bj47PGErGQFWjy1iUV1sNH9fWK70SgudjcIVRTYZx25UtGo/3TH
	 Jn2LISwlMscrSNR2Oy1raY/JJgsIk+bt1D0tIfql1WNMZRL+ATOEFUyUEnJO0c2SHelp2
	 bVKQGMJPSAyYRaW/U4F+eKcFjjjtV/ml6v2ZOvYYBXC2+XNa/gxPbi0uygm24PjpSSODL
	 m7osMDJMtuUdJqadUsps/hFvMF1NsshlFUlZmL1Lw9Y3IID+2jbFZY48MuuuoFSE8AQrB
	 n4KPJoBYPRlkm3pRV0+3iFeF05oQdKd83BHFSKFR0s8m649PY1EoAgr17GrTv/r0jnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20E1606A32D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 08:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 9fef55f8f79611f19a56ed5b684f684d-20261214
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_C_CI
	GTI_FG_IT, GTI_RG_INFO, GTI_C_BU, AMN_T1, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:573bfbca-0260-4bd4-a194-568b43ee21bb,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:573bfbca-0260-4bd4-a194-568b43ee21bb,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:1c87ae86308c112564681856b37c9165,BulkI
	D:26121416161520BV97TL,BulkQuantity:0,SF:17|19|38|66|78|102|127|136|153|85
	0|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:99|1,File:nil,RT
	:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP
	:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9fef55f8f79611f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1967263073; Mon, 14 Dec 2026 16:16:12 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 0/2] selftests/damon: add support for 32-bit systems
Date: Mon, 14 Dec 2026 16:15:29 +0800
Message-Id: <20261214081531.501398-1-lienze@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

Hi,

The 32-bit overflow fix series [1] needs to be validated on a 32-bit
system.  While reviewing that series and preparing the DAMON selftests
for that run, I found the tests fail to start at all on 32-bit systems:
the size and age maximums are written to sysfs as 2**64 - 1, which
kstrtoul() rejects with -ERANGE.  kdamonds fails to start and the tests
exit.

Make the selftests work on 32-bit systems.  Patch 1 sets the default size
maximum to ULONG_MAX in _damon_sysfs.py; patch 2 reuses it for the age
maximum in three callers.

Tested on both 32-bit and 64-bit systems, and all selftests passed.

Thanks,
Enze

Changes in v2 [2]:
- Use ULONG_MAX, obtained via ctypes.c_ulong(-1).value, instead of deriving
  the value from the native pointer width, as suggested by SJ.
- Add Fixes tags to both patches, as SJ suggested.

[1] https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
[2] https://lore.kernel.org/all/20261212083126.596414-1-lienze@kylinos.cn/

Enze Li (2):
  selftests/damon/_damon_sysfs: support 32-bit systems for size range
  selftests/damon: support 32-bit systems for access pattern age

 tools/testing/selftests/damon/_damon_sysfs.py               | 4 +++-
 tools/testing/selftests/damon/damos_apply_interval.py       | 6 ++++--
 tools/testing/selftests/damon/damos_quota.py                | 3 ++-
 .../sysfs_update_schemes_tried_regions_wss_estimation.py    | 3 ++-
 4 files changed, 11 insertions(+), 5 deletions(-)


base-commit: 2a1bf643e45aca29e09262f0dcf2bad226ecc664
-- 
2.25.1

