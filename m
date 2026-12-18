Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603052;
	b=pco3xW3YE7Ua0xz44lZOlhmc7tTxFPt/Rg5lFzznAAu/pSZXZFT32b2Uu2DqbszNwN3h
	 wAGVUZCx1MPi0pwC6p4vBtuU5noCWV8fABom2KjJtnEGPdt9iY4g75CtLjF57aKE9SWSJ
	 IqTh5tglLECrfVHoMUM0OewssaVJgJmOrfw0JwayScqROiauxUcfiG//BscA7KKJdxSlw
	 6KTID2YSBMJbmVoB/oe3KULtf3RZi/wcg0JFaAeHtZ8FE6Ddg/hkx7mSbYv1XPqk8c6LZ
	 YY7eE50Tu2vODKNGkcQL2ng6bJ9WYmBjk5G9Kn/jIpYBZur7tAofHa8vnrD/M6OT9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mg77Ly2V2BXPOS04TohcmHS58QF7RN7OZYS7s5fEyrg=;
	b=v4uLK7Sv9Od7MqTeTLFXw3WkEosEhgyRoqrnOHg7vdp0/QGc0RC2qynNdA9UVjtQpyni
	 26ucHhBCcYRKninJUNII1V0bs9AI+dAuGViYy7O+YCt5xfjtqCl5+TpOEr/rPo9+xIyNh
	 JP4TXViCxwvGKIcjGx9kMUH3ASL8wlOIjtgtDe7p6yUzxXsOYj6XjEQX6/g2tPMwGKdnO
	 WWhd5VBqTxKjWkZrrGdUTc4xaAP4kf97hw+fb67CcROkzsMoriV3/QMoDa90m1Ep2K2k9
	 mvTkGmrUdog8qskFjYzMVJ2JxN6/03ULfb6+8CqjlarV3q+Bjm/r6ZbexUPinXbChDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yYbJeYxo;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F75606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yYbJeYxo
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so5692835eec.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797603050; x=1798207850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mg77Ly2V2BXPOS04TohcmHS58QF7RN7OZYS7s5fEyrg=;
        b=yYbJeYxomh3j8OUVb8OL2G55ycWQZAuWaM2sNpLRsXSLVmlVdBoG+Yt1rL++gVDsm1
         9DiLocAWvBU4wqk0dL81kvoonNp1rp/te6YE0fnKFXYHEX+XrE61UlZ/t/ODv9oQCPyJ
         MabQGgHH11hYXNFz6oUBIL4zXMd7v0ufcMqb/H9tqo7LeIRoWU/rpqhPCfAeI7aZkYfy
         pYOxJWmgw67yWRhWMf00MjHO1HRrnOsTgezMw11ZL8KnIea971nR6HssS/qaEdQhnEmY
         Dx6Ky8Jj4SvBpnK9diD80yRF280s1zoGjTAKSWOgD5pdPyefIuzTQw4saCMNHJDgcG4X
         tw7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603050; x=1798207850;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mg77Ly2V2BXPOS04TohcmHS58QF7RN7OZYS7s5fEyrg=;
        b=0vFw9MKLa3aH8OX1ONW+FIjDYffTLnd8UGtxchapoybb2aNSuDGWkc09AQat5i7Oke
         uiZPiElNqS42NLgHcTHl/8+OkaWpiT1n/NSuP3KxrezzcONexQxYQ/BTw5sQKeQXxQQc
         vuxUIAFQh6QVCOSXkzZDJB1WfT2uc235edrH8y7sZ137VKMfYzfNUPHweAo74gWNX7uP
         shInyzpxlcpkRcRbqu1pYiDnNpQE/j5JexkZMHd7YapFAtM+to24x6U9UmxpaFAHaDvd
         MBUXkzEjb4/E8M0N26Qqn82XwICMGDlqN/ZrZ1L8dbAP6JjYNpuN9Tm02JWtwNb8T9U0
         SNbQ==
X-Forwarded-Encrypted: i=1; AL+hErFw+fdxYa2TrBR05gkVq6KLOATwpEwpP0YOttufs/jCX4HcCqOqNFas+ZMSV+dUJ9HegNNJZLxqVzFwkd2ILv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWZs67MefUJW56v/H82LWCDCQtK3kUkxUv315BgTLUztTBNK6c
	BpPVDjYKYLDJld+cz4WF6M6xrif3DK9Df7r5vI3IIsl338o//DIfHzCRUKKY3aA9FVs=
X-Gm-Gg: AZFdTZfrOs/GpLsmF4p+WS8TwOSkPRL7atRdwDio1Mu45gQS3Y8+t/iDJUxfo6vtaOQ
	haN3shAUeSjUvzVY3eHJJ14KOxGdmcIe6ntjcOe5Q4aV/B+FCYwxKBOCn3st9IpzJvK3MoGmf39
	2Zw26RRvBPYQ4hBaVJxrhIRJvXyKhcZr4ncOrzSgFo//NtCjQaeSt2ybPDS7PEECI3TDjX/Kyox
	fhNGybsVYhRKW4Yi67NQeKiy9ya1e2mOge+aFEJOPTzh5nhns1Ms/MdDjQHWpj+Ut7q9BXKArSn
	TfzI5UeYL2fKqddgcrBxRLMHjlgdn+NqCVEcap0Yx/uJrC4ncF3RspYYK4eBZQNQ65Qb4sapKlI
	gcwpMk+lipjWdmMm0Mpbf1UEcwlCs7V3/n59F2ofMqjBdoLiX7BVXn/522MAqAvl8QG4WEPp48y
	F7lMTg4ydRIHSW+Y4xhgAxqzTJnxvAn3WbDObc3T5hHwRVKaKowW0WSj6TmaILpR/sAoqu/uRos
	26O7vB6w5srZXmTVZV0EraE9qq9eaSCpcyWabvRpmB/guttnXl0HsESeckBMQYevII62lhknmeq
	1MXsxu/u/3WVsata6cFHgkr0TavukS47Rk96mA1H6NPoXYL0cPNouIJe5RCk7/5qpS0v5Ef/uTE
	tEJRwUoSwYSE4hBlhteSKYxt4oVWUKYki4BM8+u6WDbjZCBvEaR2kx3xbNWAZr8shogGSJA==
X-Received: by 2002:a05:7301:9f0a:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38a71e52a83mr7751936eec.0.1797603050235;
        Fri, 18 Dec 2026 06:10:50 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm28622625eec.15.2026.12.18.06.10.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:10:49 -0800 (PST)
Message-ID: <ab266018-f1ff-4a13-8dda-b52a214f2526@kernel.dk>
Date: Fri, 18 Dec 2026 07:10:49 -0700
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
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Mateusz Guzik <mjguzik@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
 Bradley Morgan <bradley.morgan@linux.dev>, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
 <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
 <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
 <CAGudoHFf5ed7R=t7XR1-BLB0DUYkv5d4_Hj=DFRxTWz7S9nj7A@mail.gmail.com>
From: Jens Axboe <axboe@kernel.dk>
Content-Language: en-US
In-Reply-To: <CAGudoHFf5ed7R=t7XR1-BLB0DUYkv5d4_Hj=DFRxTWz7S9nj7A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 6:59 AM, Mateusz Guzik wrote:
>>> Promising idea imho, I'll take a look at that.
>>
>> OK, so I did that, and ran some testing too. One interesting fallout is
>> that the mutex of the percpu allocator in mm_init() is the limiting
>> factor for a plain fork(). That's kind of sad, honestly. Taking a look
>> at that separately, not included in the below, just worked around it
>> with vfork()/exec
>>
> 
> That's a known problem I ranted about at length. It has some
> experimental solutions, but the work has stalled.
> 
> See https://lore.kernel.org/all/CAGudoHHeqvtK83ub1FPuc4JYk4XMxPM+Es=Pp3V0Zq-EKGBs5A@mail.gmail.com/
> 
> You can probably add this to get rid of the bottleneck for the
> benchmark purposes.

Didn't care too much about it, just worked around it with vfork()
instead. Separate topic, and didn't want to nerd snipe myself on that
front.

>> Find the mix of patches here:
>>
>> https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git/log/?h=io_uring-waitid-ms
>>
>> A wait takes tasklist_lock for reading to look at its children. Each
>> fork, exit and reap takes it for writing. With many CPUs, a workload
>> that makes and reaps tasks spends most of its time on that one lock.
>>
>> This series has two parts. The first part removes tasklist_lock from
>> the wait path. The second part lets io_uring reap many children at a
>> time.
>>
> 
> The seqcount idea did not work out?

It did, but it only helps to answer the "is there anything to report"
side of it, reaping still needs the lock. Did try it and tested it,
didn't gain anything on top for my testing. Hence I didn't include it in
the series.

If we want to reap without the tasklist_lock we'd need to exclude the
write sections that do a basic EXIT_ZOMBIE check followed by an
EXIT_DEAD store (eg reparent_leader(), __ptrace_detach(), the leader zap
in release_task(), de_thread()) to avoid a  double release_task().
That'd either be a cmpxcgh swap of all of those, or a lock. And the per
process lock was a much smaller change.

With that lock in place, the seqcount look on top of it benchmarkred the
same here. In a 128 cpu vm, vfork+waitpid at 128 procs runs at 289k/sec
on master, 379k with the series referenced above, and 378k with the
seqcount added. With the per-process lock, it's entirely uncontended and
hence there's nothing that the lockless path saves on top of that.

-- 
Jens Axboe
