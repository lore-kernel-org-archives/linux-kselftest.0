Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783408;
	b=hYDgoudAJFPMzgeORMsc4QOxnkRZEb3OFKb8s68L4VqlQvELFwUpBGRiVoOnjg/iPo0U
	 CT2ARKCD3IvjDTLOUqqPDpEmryzcyEKnARrNqn9uiOr2pM9KotOFuVhRmaDJalWhzIb3h
	 Qdllkwf1l2mMgSppz3rnNM2fzRMT78hMe6xwo35YJijuM8ycHRW4GUL8ujDD53Lzz8zpT
	 vwST6o3ucetfUr6ksTWj9vgO5IBgBs8AtUDKdt1W4Zo0FWnY+Qu/ZUCFwSx3ApKH2r6VJ
	 aNME0xVsfEAaxdVde3uFooibJSPSUEoeF5UgG368YrXZ1Y9tjwf7Pu2/HZuOxmtgaYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783408;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/RpHGwZK3wEUwUEFW+KPR1qF7Oyuik1gp0zFhbChyTo=;
	b=uWriqKdd1+Lb2h6Yfg3R9Z6JekEPAOFDF+ueTNxWbeNAiu54atdHB9kzVT0YZGAvuR0W
	 2v0J/omXIE0OcrSnlemkFlCsx0b+aQvBtaZNFtIh/r3xW5HlfbUKeM+5tfzkkhyU/2kyM
	 TLzVCwF8AIp5p3m9CE/67fJIUeL2K/H7jNGMYCf4V7TBuz8Vfx9l/jvaLA15q967ORMvj
	 MwtAGoZYxlnzqAGiLn9Un4di2WOxqGVXCNq+dmAiMVN8EFqAZbPD922uPoir5MDAMV9Xm
	 xVUYFj0S5ttd4QoQ0FU3sRRLkdItlxqUZ1bBUdd3g9t4kavmwaWX6h/mx47Qx4BCg+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DA7606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 02:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6ac7cdc8f37811f19a56ed5b684f684d-20261209
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:7b5388f7-50b5-4d10-9e05-0cb8e8d60e3a,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:7b5388f7-50b5-4d10-9e05-0cb8e8d60e3a,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:4a737c29c1c28707b4c7af44bcad08ea,BulkI
	D:261209102958VAF7XTR4,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6ac7cdc8f37811f19a56ed5b684f684d-20261209
X-User: wangyan01@kylinos.cn
Received: from localhost.localdomain [(223.104.134.159)] by mailgw.kylinos.cn
	(envelope-from <wangyan01@kylinos.cn>)
	(Generic MTA)
	with ESMTP id 313240403; Wed, 09 Dec 2026 10:29:53 +0800
From: Wang Yan <wangyan01@kylinos.cn>
To: shuah@kernel.org
Cc: broonie@kernel.org,
	akpm@linux-foundation.org,
	david@kernel.org,
	wangyan01@kylinos.cn,
	thehajime@gmail.com,
	rbm@suse.com,
	hangbin.liu@linux.dev,
	davem@davemloft.net,
	dsahern@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests: kselftest/runner.sh: return early when netns creation fails
Date: Wed,  9 Dec 2026 10:29:49 +0800
Message-Id: <20261209022949.45494-1-wangyan01@kylinos.cn>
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

run_in_netns() calls ktap_test_fail() when 'ip netns add' fails, but
does not return, so execution continues into in_netns() and the
trailing 'return $rc' reports success. run_many() then counts the
failed test as PASS, leaving a 'not ok' line in the output but a
pass=1 fail=0 summary. Add 'return $KSFT_FAIL' right after the
ktap_test_fail() call so the failure propagates.

Fixes: 9d0b4ad82d61 ("kselftest/runner.sh: add netns support")
Signed-off-by: Wang Yan <wangyan01@kylinos.cn>
---
 tools/testing/selftests/kselftest/runner.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index 45fb8ec38493..fe2e768ff7ba 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -183,6 +183,7 @@ run_in_netns()
 	if [ $? -ne 0 ]; then
 		ktap_print_msg "Warning: Create namespace failed for $BASENAME_TEST"
 		ktap_test_fail "selftests: $DIR: $BASENAME_TEST # Create NS failed"
+		return $KSFT_FAIL
 	fi
 	ip -n $netns link set lo up
 
-- 
2.25.1

