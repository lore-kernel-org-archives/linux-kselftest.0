Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696951;
	b=hwrRbLR59qu6nxxg6kRai337y8hu4LI/Y/+PFj5it5H3VW+D6mB71FFyARvjzGQ9CgCS
	 w4ob7WEhE0qIZG7VIfFMQCqAycxapx1O3bAd7pbegg5hv2X4bjScqz5EYHsWrMPLVkzJw
	 2pDsQobfk+lPhOi1xNo2YyDhJqYZaHMRxG7/3HYDWNMQpHIHEsfEnVwmEwxOZYAPdUhwt
	 otbDT0jrMsVK9wIrkw4Ny6f5cKbJN2V/l+KJCwOrdTt8TfnBgMB7RwivFinGKNfO9TBum
	 n+C6B6NY3fqfzWRw0fVx4b2H2QPmqLlgZDb+QGnyj7QceFrQ1Ch1A5jcad/9JJUarxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696951;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JJX90IiB1FGYjSTP9bJvfBCQSCIhCEzqoC9DCKvqGnc=;
	b=Yt2HALQ2MwTfAscXl5Q1Jd1MGj8tqiV3r7XwZpD2TIdr5yM7ELxRoqpY3di+LvxGk6Yn
	 oDldnPGIJLNTIFzzIHPuCFKN2PX0Pkx5wiU0e7+5Uq3zF1GfN3MT670DnM3tM9Pk807VK
	 FJ1aRb9Srmjr6LSlu08bDKUVAy6bOSrXAWarPak5RpTkA8+spUzPIZTVO6cnqvN3Y2yxD
	 zxR0Hp+ZQ5gm+p3i0Gr4g9Cyfnt6MuJt9ERNosXvUwXFxq6iMrzhAs16YDsu3iT+aPBnI
	 QwJB/Y6/anwA83Il7Kq0kTI0a2BW6NTunK6VYVPJ7UHgVy2Sq5hjiGQRltSQ/wV64MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F568606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 02:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F568606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 21101362f2af11f19a56ed5b684f684d-20261208
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:58b49d23-30d7-4f62-9e58-9f95bdf30bf8,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:58b49d23-30d7-4f62-9e58-9f95bdf30bf8,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:d96a892eac95899219e59a05850d4e54,BulkI
	D:261208102904MTD9LRFB,BulkQuantity:0,SF:17|19|66|78|102|127|153|850|865|8
	98,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,File:nil,RT:nil,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 21101362f2af11f19a56ed5b684f684d-20261208
X-User: lienze@kylinos.cn
Received: from localhost.localdomain [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 211708474; Tue, 08 Dec 2026 10:29:01 +0800
From: Enze Li <lienze@kylinos.cn>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH v2 0/2] selftests/damon: handle early access_memory exit
Date: Tue,  8 Dec 2026 10:27:27 +0800
Message-Id: <20261208022729.135613-1-lienze@kylinos.cn>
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

Both tests start access_memory and read DAMON data while it runs.  If
the child exits early, they end up reading data that was never filled
in and die with a Python exception.

The v1 made them fail with the child's return code.  However, SJ
pointed out that an early exit of the target does not mean DAMON is
broken, so skip instead.

Two patches, one per test, since the checks differ: wss_estimation runs
access_memory with 'repeat', so counting the collected snapshots is enough
there; damos_apply_interval expects the child to finish, so it checks
whether the scheme stats were filled instead.

Thanks,
Enze

Changes in v2 [1]:
- wss_estimation: count the collected snapshots rather than checking
  proc.poll(), so that a target which exited after enough snapshots
  were collected is not skipped.
- damos_apply_interval: check the stats fields of both schemes, and
  reword the message.
- Use kdamonds.stop() and the kselftest skip exit code.
- Cc: stable@vger.kernel.org

[1] https://lore.kernel.org/all/20261206095226.310682-1-lienze@kylinos.cn/

Enze Li (2):
  selftests/damon/wss_estimation: handle early access_memory exit
  selftests/damon/damos_apply_interval: handle early access_memory exit

 tools/testing/selftests/damon/damos_apply_interval.py     | 3 +++
 .../sysfs_update_schemes_tried_regions_wss_estimation.py  | 8 ++++++++
 2 files changed, 11 insertions(+)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.25.1

