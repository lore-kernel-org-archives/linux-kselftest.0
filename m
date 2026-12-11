Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967330;
	b=rJkiKZrVBMp8WnJPkWRcH3ddExcA3c2zMFlxANM/AyWehwBov6PlVHb23B4Y45VquB19
	 CAR2PX+uy7OL1fc83oJKjw3Jo5/QTnrYiw7P3xWNL8NmMJYQiuYomMMpBd5m99GfUl+ca
	 tKiIFbYH2uZYLqx/xUz0Yf2Id9QZYZ2YMoHz0qOhB4mFgM+AzFDzXltpzh7JObkPr3fiW
	 FaSeDydjZo9nUYINLKDIb8JiNf0OxmCNiMNqFMkjPkBiZP16eRx/GCXeoArO0Rg/4zDzT
	 PPboyGvLKoh907r1S5lt3uwYttKT8aecory8n1ECoi07mjL3anWvetw/wDtI+c3TzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967330;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jzb5HVxBsetL/g4TgbzTE3ul6ATFHFeRn9x5DbkwD3E=;
	b=BUupy/44X4mBmYvqvFZMhn3iymoUYw6PgB7wuA4rOZC3nsY3JrEZyeJSJCvyGpODL1V9
	 p8xNm+0bpaCa/o6AKckgiHuhHdFPHF1luWiPz2OfUE4ryeQctvBwamQdYSIdWibhe3Ket
	 MUcbvr6eWT1jik7n4KslUaMZFr0Y7CWJfR3muK5M1sHqhcqhO4XoWgrEpDv5jYsfKoMdP
	 qcskUH0ElrtGYsgfPwfHJ+KFcdswdaGtE/1qaD6QanxJ548goNJB32NppzmtTlmELL5hD
	 u7SrJXwADkRm103QQXr7Mrplhu4Hg3b+BsdBjc3pbcGCbA/KAMFbGcOam89nZxN6DzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EA2606A325;
	Fri, 11 Dec 2026 05:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EA2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: a3b73a12f52411f19a56ed5b684f684d-20261211
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:d089235f-d718-4357-8722-354f56ff9ca5,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:d089235f-d718-4357-8722-354f56ff9ca5,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:646bb6aa985fc20907291448e6cb94ee,BulkI
	D:261211133518SC3HJ16B,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: a3b73a12f52411f19a56ed5b684f684d-20261211
X-User: wangyan01@kylinos.cn
Received: from localhost.localdomain [(223.104.134.159)] by mailgw.kylinos.cn
	(envelope-from <wangyan01@kylinos.cn>)
	(Generic MTA)
	with ESMTP id 341553277; Fri, 11 Dec 2026 13:35:13 +0800
From: Wang Yan <wangyan01@kylinos.cn>
To: jv@jvosburgh.net
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	hangbin.liu@linux.dev,
	przemyslaw.kitszel@intel.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Wang Yan <wangyan01@kylinos.cn>
Subject: [PATCH] selftests: bonding: fix shebang of bond-break-lacpdu-tx.sh
Date: Fri, 11 Dec 2026 13:35:09 +0800
Message-Id: <20261211053509.544014-1-wangyan01@kylinos.cn>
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

bond-break-lacpdu-tx.sh declares '#!/bin/sh' but uses two bash-only
features: it sources net/forwarding/lib.sh (which uses 'declare -A')
and uses the '&>' redirection. When /bin/sh is dash, 'source' is not
a builtin (dash only supports the POSIX '.' command), so loading the
library fails; in addition, dash parses '&>' as a background command
followed by a redirection, making the test's 'if' condition always
true and the test falsely report PASS. Change the shebang to
'#!/bin/bash', consistent with the ten other scripts in the same
directory that source the same library.

Fixes: 9150820c8830 ("selftests: bonding: use tc filter to check if LACP was sent")
Signed-off-by: Wang Yan <wangyan01@kylinos.cn>
---
 .../selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh b/tools/testing/selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh
index 1ec7f59db7f4..8cf89d3928f5 100755
--- a/tools/testing/selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh
+++ b/tools/testing/selftests/drivers/net/bonding/bond-break-lacpdu-tx.sh
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
 # Regression Test:
-- 
2.25.1

