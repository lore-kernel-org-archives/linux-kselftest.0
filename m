Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735813;
	b=4bJXLudEXog6CB5e1LqKcb7vdpIy21smwjTphk9aTkR1ta1WXpnCZt0OhATzR5WPXZKu
	 SGqhKQgJISwoY9XsUzGXK7/iQyashn0rYxBNF5jjx2/ndwWJFNU4ooMkenmuPmhHzZBV2
	 MAfnw/un3fJZpyHk96HUB/2XlHXP6uX4cfSb7KFraHyUInBgeiTSctz0w6UY6TKcjDx0w
	 sdenOqxjNdydsLbxMwKVa+OGNFRF1DAUg0o470V1Y9OGDtwILr+7ibp3PB39VDr/hsXMq
	 +oTW9xt2T0o82YLDS9iN8XqoWm7VZBHyd6AGK6Ysd2MHrkp1HP0W8I2jmnfWgUMjyMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735813;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tITjrHavcTOgj6U8YHn4JChjzcjG4qdDf6HcCLOumBU=;
	b=VM1Y9Qr1JLkOUVk/c+3cEHWuc+jiysJCHZApdJzQxAmp/W2jqYKvrpCBeU1bW6HghTj7
	 YfI+brH2++Z1lIVsMkffSIez44aVauT3LapznhUV7ThR22ruWifTTfYxOMtA+wlIu3jQh
	 3GMZvuoVasomAgT0zQr8F8bjKo4kHuMHZ9kAlL7yZnp5f6SAoJppdUneKbnQihEG/xsWO
	 OCxpmJvVrgxgqvWVbmKvEeiS4+UcK+mAqLE+gkQ8Zlo/bMFK8ssIPPEWNxOUSKpvEbfBf
	 rIKHmKvzQrSBIMjePVmaq6UZR2F86mgLv8URrfqE40AZlR3Vrk3EEeKiv9kqax1M+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472DD606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 13:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 9c54f4c0f30911f19a56ed5b684f684d-20261208
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT, HR_TO_NO_NAME
	IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, CIE_UNKNOWN, GTI_FG_BS
	GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:04d0c729-ce17-4f52-bfbd-f92db8e13d1d,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:04d0c729-ce17-4f52-bfbd-f92db8e13d1d,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:f568829cc5c2bb445a774a2680894017,BulkI
	D:2612082116469GUYXVJ7,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bulk:nil,QS
	:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,A
	RC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9c54f4c0f30911f19a56ed5b684f684d-20261208
X-User: wangyan01@kylinos.cn
Received: from localhost.localdomain [(223.104.134.159)] by mailgw.kylinos.cn
	(envelope-from <wangyan01@kylinos.cn>)
	(Generic MTA)
	with ESMTP id 1601110227; Tue, 08 Dec 2026 21:16:42 +0800
From: Wang Yan <wangyan01@kylinos.cn>
To: shuah@kernel.org
Cc: broonie@kernel.org,
	wangyan01@kylinos.cn,
	david@kernel.org,
	thehajime@gmail.com,
	rbm@suse.com,
	hangbin.liu@linux.dev,
	davem@davemloft.net,
	dsahern@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests: kselftest/runner.sh: fix netns mode for non-bash shells
Date: Tue,  8 Dec 2026 21:16:38 +0800
Message-Id: <20261208131638.374679-1-wangyan01@kylinos.cn>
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

Commit 9d0b4ad82d61 ("kselftest/runner.sh: add netns support") used the
bash-only '&>' redirection in run_in_netns().  runner.sh is sourced by
run_kselftest.sh, which runs under /bin/sh and is typically dash on
Debian/Ubuntu.  There 'cmd &> file' means 'cmd &' plus a null command,
so every test is reported as PASS, its output leaks to stdout instead of
the log, and the namespace is deleted while the test still runs.

Use the POSIX equivalent instead.

Fixes: 9d0b4ad82d61 ("kselftest/runner.sh: add netns support")
Signed-off-by: Wang Yan <wangyan01@kylinos.cn>
---
 tools/testing/selftests/kselftest/runner.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index 45fb8ec38493..91b05b0d6e15 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -186,10 +186,10 @@ run_in_netns()
 	fi
 	ip -n $netns link set lo up
 
-	in_netns $netns &> $tmplog
+	in_netns $netns > "$tmplog" 2>&1
 	rc=$?
 
-	ip netns del $netns &> /dev/null
+	ip netns del $netns > /dev/null 2>&1
 	# Cat the log at once to avoid parallel netns logs.
 	cat $tmplog
 	rm -f $tmplog
-- 
2.25.1

