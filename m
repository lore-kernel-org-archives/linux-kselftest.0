Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583814;
	b=4QSPn3KOUzhed+zmcW7EzETdOe/nDSHW7SfSWRu2HHu80UU4Ze3C1ih7bTCGrjIlaiRn
	 CQp56xuAFcTYWHPxfe7bLXlw5RAzUECtyiSHyjIVYaOmHtArnlawT5/7Pp5fPVjoWGl2C
	 kK3kBnUouxm7P4DM7+5asm02FthBDGKWP5S1wUl2M8n4y4KmhMxs/L6dfWeshjdqu+h/m
	 cb6f2pY4n9/+MCGp7b4XzCF7l2ZF3qbJh7ssWtyHzBvs+90iQmHT/ItJZli10h+klbhze
	 oMcHZMi0X0s+RY2N9pnGstzPSZMLmPj+DwgV28DVYCzVq1ubKeSSjvg7yKhhzDSJNgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583814;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cgmX0x0nCEcVvMWRabrtdvug/mMezY/ydapkgDvPHek=;
	b=NhCZpr5oBSH2BRspecjaM1VnPfRAL15gTR9oA0i/+iToSsMXEDb8hGSTy5Vr9skASmD7
	 uzlBdd5FEXEMw5nvobAwSgH1UhjOb2e+l0ugzVIewLJqi/ZLbtPaBzzefdTh5HekEa5um
	 iZFLZrSk1IQXVmZXuwFHyEdoMiMIBrglUtE5gdhTsRjzrNNboBGaGg7P2y3uOYOP8O5jh
	 5KFgAt18ieNxcay+FcP6dAju3e7nL8aF2f7GuwU90erN6g7NlxTxsNtjXvcAazAqoomTb
	 z9ig/p4e45HAwzrMZ4xC0UoEsCJSOy9NY44h0QKeR/vhHlpxQ2rn+5SCphzHmNjp28Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D731606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 08:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D731606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0396c556fac011f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5c243409-c3a9-4c56-bbaa-2ae60211d293,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:5c243409-c3a9-4c56-bbaa-2ae60211d293,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:adf614e8513113d62fdbd49f6ac8020a,BulkI
	D:261215171216SDZEQX7Z,BulkQuantity:12,SF:17|19|64|66|78|80|81|82|83|102|1
	27|153|841|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,File:nil,R
	T:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP
	:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_OBB,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0396c556fac011f19a56ed5b684f684d-20261218
X-User: lienze@kylinos.cn
Received: from [172.30.70.81] [(39.156.73.11)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 280328345; Fri, 18 Dec 2026 16:50:02 +0800
Message-ID: <abd1914a-afc8-4582-8c41-8d2dab62a396@kylinos.cn>
Date: Fri, 18 Dec 2026 16:49:48 +0800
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
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is
 missing
To: SJ Park <sj@kernel.org>
Cc: shuah@kernel.org, damon@lists.linux.dev, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org
References: <20261217145457.170728-1-sj@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <20261217145457.170728-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Thu, Dec 17 2026 at 6:54:57 AM -0800, SJ Park wrote:
> On Thu, 17 Dec 2026 21:33:03 +0800 Enze Li <lienze@kylinos.cn> wrote:
> 
[...]
> 
> Thank you for clarifying, Enze.  But what I am suggesting is changing the drgn
> error handlings.  E.g.,
> 
> '''
> --- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> +++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
> @@ -51,7 +51,7 @@ def main():
>              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>          if err is not None:
>              print('before-commit status dump failed: %s' % err)
> -            exit(1)
> +            exit(_damon_sysfs.ksft_skip)
> 
>          kdamonds.kdamonds[0].commit()
> 
> @@ -59,7 +59,7 @@ def main():
>              dump_damon_status_dict(kdamonds.kdamonds[0].pid)
>          if err is not None:
>              print('after-commit status dump failed: %s' % err)
> -            exit(1)
> +            exit(_damon_sysfs.ksft_skip)
> 
>          if before_commit_status != after_commit_status:
>              print(f'before: {json.dumps(before_commit_status, indent=2)}')
> '''
> 
[...]

You're right, I tried your approach and it behaves the same, with a
small diff.  I'll use it in v2.

Regarding sashiko's point about 'which' being unavailable on minimal
systems, I'll fix that in a separate patch to keep this one focursed.

Thanks,
Enze
