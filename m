Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897385;
	b=iKke2f/RsF+VKuxAP2D4sL5nyQFFQvw2keSVGaSrPdba5DwKURyJmm0zVlOR9RDdhRvI
	 4iNvcXTaoCI2ZnbuHDdjTAuVHoeCKjVzdStfTyvBKiYfJBCsoZv6PDiYr1AbNkG94TUjK
	 E8t8jkMOnVfp94tSp/JqGK/Y+uG2hXNA/qI80cfwOVC1ENLnDsgW+Ygoxo3SMdVmMCq7k
	 ZuIMMjCa19TZgrTatvR898aMtJtohPtPQZ/Elu7ncCb7niDE5tJ8aGQhRe0n4gtsOcW5l
	 k5/PJYEUgiyo6cFa2lNJwEU10Tsfq+TfxcFHmdljG8GA4ROSMmo2Tc6cePrNdRvkZVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897385;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
	b=4xLYW58dmwmE2WaM5Qag/yTswVQcn29Oea6s2PznhrJFpzdoAHWoxDzMnvyO8xoCEP/t
	 K+KqUO14ERZf87eJ7BLWLF6U88uUVvO7ORHNuUDqUz1YRpp/pVDiUXDzaV/dyz6HWv+k+
	 qEFUgf3RCFULTBf2ppk5XzzPcMdjwx41firMQa8ltHyBIvLhx+qQ2rThNKqH9pqJoDA7C
	 +QT7UgM+OpGZqJJ+JpLzweRwHzqJbCM+YY4zT8D+VN+g0tuWjWfbJ8Qzk5AXUBRBRd/RP
	 9nVJjFQOnijuLDMa6I47QYKxeYbnwNzTHynlcZDiDDoQw9XgxUFIDnXaOQv0SwgExsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WqiULrLd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KhRWFdHH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB5A606A6A4
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB5A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WqiULrLd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KhRWFdHH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796897381;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
	b=WqiULrLd1DrjvX3GaVYtYHvN3jE4BIxX3iB6yEoB96Zk9Op+FvjPX0C03VKhoEWFLBmfJ7
	3VuXBFdBBB/V0tJn+/Ag/ltDURFEgc9KF9HQeUQVZdBV9NS3nayOYvzuUzvLf3HjwJU+c4
	rzG3vyoa5qinF7uujzX8yxS+PamzXHc=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-396-sGdmUlN8O9acMD0xcnFTgw-1; Thu, 10 Dec 2026 10:09:39 +0000
X-MC-Unique: sGdmUlN8O9acMD0xcnFTgw-1
X-Mimecast-MFC-AGG-ID: sGdmUlN8O9acMD0xcnFTgw_1796897378
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso257565f8f.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 02:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796897378; x=1797502178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
        b=KhRWFdHHQLci0l2H2s+VLJ2QM663d0Xzfg3+7zbRV4kAdFF/DbLbfK+S0ewGNCaFql
         M90BajbqK0sPL/KVGPPNzLdnW6Vf6Ad1OaMnmRdNow3/jsnWHd3Pvzs6MzM8ONk1b+q6
         REl0hZVRz9kmWpYe/Be/eaWJcMvYlGRQdWvL/Xb3tLStEONovlT9+cvpp60pGwNo1a3+
         e+mT/56pXk2U5yjVoupalSTdZPjWI2yKgnJgyEiNy9/fj3zltT/i4G7QSHCPjbtcewlD
         7z+DXzERRjQJF6zDxFsFZstOCT9h7K0BgWmnUOSGTaUmTwv+++Pyrz8BrSLXdB7wFwsJ
         A9jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897378; x=1797502178;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=unH2ysGdOnu8PEDkb+9Loz9K9QSZDN/ezWXPyjdEdHw=;
        b=KKJDLZyhsh7T3/a9VspQgsrSBYiIfWouJgvK2Q4zXBdWQgDI+ent4sHQXAk8UEi/Gu
         c5n9k2dMbMMAEFObo8BWqktEzSHJWBarWTFdqYjEBCSiBaxGH7Zcyvg4hnchTPXAmZY3
         vRcG4pWXqhC0vFOD25qfR6saRkCHTI8nevMTMuVRMZ12k5UBpgzcn8eWSy6BIVfLlblr
         7iYM+G/OPtL93YWPAaQs+TbxrgCZEP3as6rB9gLdG4rHnvpiisNixvUEfe7k5iGlKd5M
         IqdzRbzsAPIiI46xiyiGMLOo8d3EEraVQBf/jQPceXe9SZcQAlbzGQGUkh2jgpDgfsJt
         +83Q==
X-Forwarded-Encrypted: i=1; AL+hErFz5MesdqMXqSHFiGb1HZUvV4GqgbvXQoO3+f2QkNs5P13EB0MaKxJ/eHQf+WWecdGB/RevPbAw5FLrgUmWGZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcIHoq3isfrFvWCc4bHL6OsQ0EyIGVMAEqSfNTsRRqjIQbnUvd
	c34SturfP0OAwWF2vNHZwBd8vKGq/urKcr6LVg7+2ApdmEjUSm+1ct8LaLRUq6daV6p9V2yIoWg
	Yp6JLWuWmZjdTIp4S72UqZCTsjLzoqldvpuoiSseT+ELfmRJvlklKL1IZi+7S9iE6ouvWUxWuGC
	BhKg==
X-Gm-Gg: AZFdTZeKifXgbh6npH7z+ekUkvjsSF+gA2jnhlHXegqplxH/pXFlF3MmXQEyo6QlsAi
	oPm965z46BMe+k+l10BjkMzt6+1x5SFgQwxdeqpe6HftuTexA5dqBoN0ucolRe7qWSwjkxT0Otc
	ldK6+8xMCckrREJsMon9/AnP1h1V7qpzsrGjvqG8e9U2/4cZB9Ir26sqvpxEzjuaXJp0TSXNXSa
	7NUrzsnJsjlAEBvQYwtg5NDsEQ0rin5A6Ckw+aT5vVtazrIbfxOKeLYwiHsp4OLu1NNNQkE/6kb
	1hZHzCcHT4GifLOLTqiMmDbgc7aU09BoZRYPljT26tT2L7hHPdFSdTb9VLmj/GCyf890aEZu5eo
	nIo509oeCYp4bpl964OfzJpHJCrvnCue1+v2StzFYf2BF2j7BTaOFpyu6S0jaonsYAFJWb5p2pi
	IB6DE1xsTH29aEWshj2REy0hRgPesc2C7Wq3HG5T9Lw8yu
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10140828f8f.31.1796897377908;
        Thu, 10 Dec 2026 02:09:37 -0800 (PST)
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10140782f8f.31.1796897377420;
        Thu, 10 Dec 2026 02:09:37 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm11281311f8f.35.2026.12.10.02.09.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:09:36 -0800 (PST)
Message-ID: <1e41dd9e-640a-46ec-ba14-b31c5fdee285@redhat.com>
Date: Thu, 10 Dec 2026 11:09:35 +0100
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
Subject: Re: [PATCH net 3/3] selftests: net: test that RTM_GETLINK answers
 from the target netns
To: Chris Bannister <kernel@cbannister.uk>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, regressions@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261129223628.2167924-1-kernel@cbannister.uk>
 <20261129223628.2167924-4-kernel@cbannister.uk>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261129223628.2167924-4-kernel@cbannister.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 23:36, Chris Bannister wrote:
> Add a test for a property that RTM_GETLINK replies built under RTNL
> lost in commit e896e5c0734b ("rtnetlink: do not acquire RTNL in
> rtnl_getlink() with RTEXT_FILTER_NAME_ONLY"): a request by ifindex
> is not answered with a device that has left the netns.
> 
> The test does not need to win a race. It holds RTNL, queues the netns
> move and the request behind it in that order, and goes on only when
> it has seen each of them wait for the lock, so a kernel that looks
> the device up before taking RTNL fails on every run.
> 
> A SIOCGIFCONF ioctl holds RTNL for the test: dev_ifconf() copies to
> the user buffer under RTNL, and the buffer is a userfaultfd page,
> so the ioctl sleeps there until the test resolves the fault. The test
> then sends the RTM_SETLINK that moves a dummy device to another netns
> under another ifindex, waits until that thread sleeps uninterruptibly,
> sends the RTM_GETLINK and waits for it in the same way. Both are then
> on the wait list of the RTNL mutex in this order, and the request has
> done any lookup it does before taking RTNL. Once the fault is resolved
> the device moves first, and the request must fail with -ENODEV. With
> a lookup before RTNL it succeeds, and carries the ifindex the device
> has in the other netns.
> 
> The order relies on the mutex waking its waiters in the order in which
> they slept, and on RTNL being the only place where the two requests
> sleep uninterruptibly. If the request is nevertheless answered with
> the device as it was before the move, the test is skipped.
> 
> The test needs CONFIG_USERFAULTFD, which is added to the config,
> and is skipped without it.
> 
> Testing: on vanilla kernel.org builds in a VM with CONFIG_USERFAULTFD=y,
> the test failed in each of 20 runs on that commit and on v7.4-rc4,
> and passed in each of 20 runs on its parent and on
> v7.4-rc4 with 1/3 and 2/3 applied. None of the 80 runs was skipped.
> 
> AI assistance: this test and this commit message were produced by AI
> tools directed by the submitter: Claude Opus 5.5, Claude Fable 5.2 and
> Claude Sonnet 5.5 (Anthropic), and OpenAI gpt-6.2-sol and
> gpt-6.2-astra via Codex. Claude Fable 5.2 designed the test.
> The submitter read the test and follows its method, and has not run
> it.
> 
> Signed-off-by: Chris Bannister <kernel@cbannister.uk>
I'm sorry for the latency: the series was dropped from PW and risked
falling off my radar.

The fixes LGTM, but we are trying to keep the net PR as small as
possible this late in the release cycle: I'll defer the self-test
to net-next. Please re-submit it after that the fixes land there
(likely this Fri)

/P
