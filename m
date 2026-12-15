Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314436;
	b=aptHoBwervOvDH6knXBGvAovhHxgr6v7sGrRvFeN51ONwvOG2xX6eKhOt4tGGydgpfzE
	 xcuKXAlS2QG1eWCqsqG7Vgq2FHetLN3hpGjrTKgsE/+rAqnpWMzFDEv4zR6fvLLYrP7eB
	 rMTS4gvEBIEshWOJob0JxUKhzeqZXPFJ2GlqzOnn3YBmNi2VB49F9JgyeKsGF2vOqcSx5
	 5iGSHLGQP6z8iMNcdbaqcUfwk5d8BK12jWc8CksrcVFU6n0UzU3fgYb8gFsl9vidrKHbv
	 9DX/0xFmUBPCodITujkYNleJ7boQm1byh8B1rf8+2fEc1C2HXP7Cjbg1fCb9LtJbDMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314436;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5srQXPpLC7OFyxjg7sBGE/fNb/ygfa+WSKb8E+V2t0k=;
	b=y+XCtsiyvDYrO2oVdX9BNPV8kE+OSQuHIBX4juKwQoah8v1oMkkH8sZYLmsIVHwaeK+G
	 eFPIb3hNjKQgJYhlpXOzdLY5/hY/WOWqarkaV1Q4ezGnqUSnjR/TyiedG3PiPja/YZbWT
	 hdxQgoAXYKN8Tg+5Qs6J8T+HsPsAVarPuuXnf7l93rRNN5AmuhWKZGGkysa9z2PaX2NcB
	 xkbvK5UwKy72U3b3tQ6NGfgvK8+WSTl2WeFLQZT6kgcddnWh57qqRhPoF/z7YuEZKT7W9
	 g23elqrbx9rD0ARE3gVd0y7ID2vrU2fuwSfVawxOqZt2WQwC/rpJ5a5bdNlyYNybESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA24E606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 06:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA24E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cea28a3af84c11f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:0ab14a20-e4a4-4db2-9044-a192281ab319,IP:20,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:15
X-CID-INFO: VERSION:1.3.19,REQID:0ab14a20-e4a4-4db2-9044-a192281ab319,IP:20,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:15
X-CID-META: VersionHash:7db8b62,CLOUDID:3f6184a4de48b9ee1ced9e372eb5b641,BulkI
	D:261214162157I1KUAZH2,BulkQuantity:3,SF:17|19|64|66|78|80|81|82|83|102|12
	7|136|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:0,Fi
	le:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cea28a3af84c11f19a56ed5b684f684d-20261215
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1580475538; Tue, 15 Dec 2026 14:00:19 +0800
Message-ID: <cefeb412-c814-453c-946f-2b0674f74168@kylinos.cn>
Date: Tue, 15 Dec 2026 13:59:56 +0800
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
Subject: Re: [PATCH v2 0/2] selftests/damon: add support for 32-bit systems
To: SJ Park <sj@kernel.org>
Cc: shuah@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org
References: <20261214152522.97165-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261214152522.97165-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On Mon, Dec 14 2026 at 7:25:21 AM -0800, SJ Park wrote:
> On Mon, 14 Dec 2026 16:15:29 +0800 Enze Li <lienze@kylinos.cn> wrote:
[...]
> 
> As I also commented on v2, please share the revision plan first and wait for
> additional comments before posting a new version, from the next time.
> 
[...]

Noted.  From next time, I'll reply to all comments and share my revision
plan in the previous thread, and give others, say, a day or two to add
comments before posting a new version.

Thanks,
Enze
