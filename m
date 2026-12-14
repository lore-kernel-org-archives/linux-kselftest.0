Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236543;
	b=mLNHuMmt9mz2pr7nwVeQ0JAAJ510Bk+gN9dge0RCKgVtTp6C2Axt2mf9J3TYhuqx5Hzr
	 I40zT/E5y2MqJFvMxCkKm0Zb6Ls26yQbUstQq33BRsTV+6DGEdramfEC1aXSPG0TjnOVr
	 rUwp7FjG9/xXXfy7yN8mMNfJam+c4wMHQQJKYJF01j9wfHA2zTb1qwQdNhlpFvwv9ZbYj
	 GXGO2obIP37/eOWc2SM+g4n8uSVSkaHr+Atpmb/+3ZWU/Wnr0T+X7kaAf+nLCIV1eV+h7
	 rara9bwxaM7LKcx6dSF6NiZ0o9LNJdvjUOWeEBXy+XVaZB1mDqFwJGa4QWDBJceXlWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236543;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uSytIuqXyjfE7J2AVL2FVN+GcQv4fuZdC+cDbRyzRw0=;
	b=NqtoMtu+0MPYFeLxEtrm/DiESOyi5H0VDsmBnIWSVbklO8vWMIJ3gRXru76nfDt4yiOb
	 uwyJYP+XzRfb5vi4alddS/iAllnsKAfdUwC9lcr5ktQheEwCa/yG0tbotCb/ovs0eTWlb
	 isRo5DGNphD80lqFTtG12tdtPMYQeymGXkh4vY1sBEokLr0OweoIxyqUNbUPiA34RQmUF
	 2x028fOvYl2v4tlC91ryM92P/j3Dh501AVOo2OmVWv1VcVlpMTQK83ytehcMF4DcqvA4Q
	 sASWUB8u/rrI3ENttNgGsA0MrdIn1GRaxHwc5Uqu6xCTNNW4D4Of/0FeoCikDh2eJig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205DA606A334
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 08:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205DA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 77c6f102f79711f19a56ed5b684f684d-20261214
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:e53bf522-0af0-4f8d-92ba-631ce5417169,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:e53bf522-0af0-4f8d-92ba-631ce5417169,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:9248b8742eaf89a2f40a9312aa8ebf42,BulkI
	D:261213010636U1ZA5HPQ,BulkQuantity:2,SF:17|19|64|66|78|80|81|82|83|102|12
	7|136|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:99|1
	,File:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:N
	O,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 77c6f102f79711f19a56ed5b684f684d-20261214
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 931029242; Mon, 14 Dec 2026 16:22:14 +0800
Message-ID: <4cf65a09-5e3b-4082-89e4-06549436ac27@kylinos.cn>
Date: Mon, 14 Dec 2026 16:21:52 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] selftests/damon: add support for 32-bit systems
To: SJ Park <sj@kernel.org>
Cc: shuah@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261212170620.159667-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261212170620.159667-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On Sat, Dec 12 2026 at 9:06:20 AM -0800, SJ Park wrote:
> Hello Enze,
> 
> On Sat, 12 Dec 2026 16:31:24 +0800 Enze Li <lienze@kylinos.cn> wrote:
[...]
> 
> Looks good overall but I left a few comments for minor things.  Please address
> those.
> 
[...]

Thank you for the review.  All comments are addressed in v2 [1],
including the ulong_max conversion and the Fixes tags.

[1] https://lore.kernel.org/all/20261214081531.501398-1-lienze@kylinos.cn/

Thanks,
Enze
