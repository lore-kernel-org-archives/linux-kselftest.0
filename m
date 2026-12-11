Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955853;
	b=uOcWcLTwNl99cGBHUspx81QxyTSjy4LByDX8Wg6aIGRCynCthUnHWuZU8CSRJV/EC0oj
	 i8aM4vWLud6o3uGLdXrn2/plUW6rZIOIO/RHVyXf0Tv/uRMLRHnzMP9+TbzavD6c0L2aN
	 QXN974PHt4medaHhF9TipH+oxirHVj/8ZwgeTFGLHL2JRIvqUErCaiRp6yo5EboiSt5aY
	 0OQhfY91Bn/UP7mPuQORTF0wdd+Tk2YIHiOfwyLnzNWd+HYc6CJ16S66gSM92kFjZYaVz
	 fb+3be6fk22AO6aOnZjU3HiyavBxUIFc24MY6jX6SaPJgBc2ME/TFOU2p8z2BjXxJQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955853;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ajDPi9TeydM9d+m22Pvarr8lXvUoJezQDDhwzWxBPU0=;
	b=kp/pus219Yj++iMePeNqbg3XwQeILvTtJBSbTKbDhh1Jee74G18iWPQzFq3V9tjsdiMd
	 j5mlGsAvtDWO41cEFqN+7YXw7velknKdSkV2hwLRSY8EpRipMf/Vd85cASnAMzQCecnjD
	 387UuBc00xDhK5bTXFY0k1R8TrU8VESMWu/UbtesP9iWe9WWrnc5t0RwQHp3+Yzxfhtnn
	 AWat/qVuC7iRSU+8Z4HDqR+ORzmrLi8eyeeKgVw4ValxeRkXEynrsE5bw9oieEWeI09+1
	 8vT6R9OpmQ2TTp+yQfVVlTaeR+dfYqKENvAUU1Rlof3qzxx9NVHwEcsYPkvynJmOxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tj0X8xLK;
	arc=none smtp.remote-ip=91.218.175.59
Received: from mta0.migadu.com (out-59.mta0.migadu.com [91.218.175.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5DB606A325
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 02:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tj0X8xLK
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qRUm4RBuWeACJBe4JRhwzXr6FPE9jBamyjvv3rtURKk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796955851; v=1; x=1797560651;
 b=tj0X8xLK3kJyuL18zOooD5uhkrTv2LhY9TfwcWs1tJl1gN83B/rwiLRG+t+m01SiGgCFKyOD
 aLoi3oht0OyA7ZYzJOufnERigNWiDr6cCAqfI8VGaekTyGolDKPYZAStFWXsEVvwdESboi5cuZO
 /l/Iw5lkNmQa4pVZAck02gI0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2a4f5f9aa6d96b17;
	Fri, 11 Dec 2026 02:24:11 +0000
X-Mizu-Trace-ID: 2a4f5f9aa6d96b17
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
Date: Fri, 11 Dec 2026 10:23:52 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Hongfu Li <hongfu.li@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Shuah Khan <shuah@kernel.org>,
 Mike Rapoport <rppt@linux.vnet.ibm.com>,
 Haifeng Xu <haifeng.xu@shopee.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: 7bit
Message-Id: <20E268E2-B75D-4ED4-B27F-24311325F440@linux.dev>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
 <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 09:38, Andrew Morton <akpm@linux-foundation.org> wrote:
> 
> On Fri, 11 Dec 2026 09:23:58 +0800 Hongfu Li <hongfu.li@linux.dev> wrote:
> 
>> This series fixes error-handling bugs in test_memcontrol.c. When a
>> read or a syscall fails, the error is lost and the test reports a
>> pass, hangs instead of failing, or fails for the wrong reason.
> 
> I see no problem here ;)
> 
> Thanks, nice easy little fixups.  Added.
> 
>> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> 
> Does this guy ever sleep?

No, He's a daemon :)
