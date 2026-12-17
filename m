Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797480404;
	b=TKHOexlK07JOB4yTcDjBsi5EVyRGZRMb9sl8V4GaXmq92m1sFDRgorVLzFGP27b+n/Bf
	 qwUaJc8eLzEqK2q6g5IEbqObZcgnlgVu6reSf5PaSzazrTUjXlztzTxOsKHQeQOQieC8H
	 fiO+gpEY1JusaCr/vZh4hnWvoIhhIE3TSa9J5SlyYVmziSTjb3ys3lez1Kv5RVpZw7LsA
	 7WLL30Ds8I7FyS+FMCZu9y7RkS8mAwKgm/rNnBAhw8vWhuQ9zYRfroLja2BfFQCZpXIb5
	 w5TGCCeg3Qow+61gFntbauzksU4Un0ZTqVv3CUnYGlOUCsbE47QSCk+ah+8vayXtc2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
	b=kfHHRI7Bmw6cel9b3pUMVNw/sdLdtu1Fy7pO7Fsvm5O1wnErEW82T5qeliHU/Z6cPSu8
	 oJIOcGAvP3aNp1EVSzp7INa3xHMpimfK9ZUIUC7RxctLUsIzq4aUCdtH/1699qT5gk3hf
	 c1b5sb4BlUhnJMIXaTO0W+9+82KKUGfMJxAFmTMYjuhMaFdvL1UL5LYhYUa2beT2M9zvT
	 JicKUma3GhLBDXodVqrCw3W+m3xdBgfH15lvv5ZOtcopX02216oNV2aiwsgPW4RcthELI
	 yrrKuumPdf32gzoTYtuL4/aBxcrhky2PhKWw1xdUxJjFh3a1CwtPwKKk+TBlxXWU+dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=UpNbMJNk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53668606A320
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 04:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53668606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=UpNbMJNk
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c526cd606f0so52793666b.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 20:06:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797480403; cv=none;
        d=google.com; s=arc-20260327;
        b=PFWTeJRxtTtGg2BB0JVq/0KG3Vyq+rDQauj0S62JWdjguAIYQ5qmPJO1y2PJczq9ic
         rMy0KBP8Bzlx+e+FQkcLrvRuJ4PuRL7628NpbcL5pgdz10LuGjoF/D6nk568wgVfflq9
         7FMYriMDNW+UGC9WTby0C/67qh2rckpqb7oNcjspqj9rLt5L6d2VPQ/gYKyquftdLadI
         nkOSHMqO5EKoCOlkxFC3FvbxoouwoK1TOAGQBYT6B0B9EpNDjtTWyBJ04LLTCS56Vnoq
         Jo6vSztw6CmQGblqI4sHLOex+yHdoEFYZYyPHsd+FZB7MqHG9OmGYIk8muGQRlO3oD+Q
         gHpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        fh=o0GF+mLj7NrHf6JmrM0BR9upFN6Qaw4YlEeZaocvj7s=;
        b=HkfraqBm0BCPOmJOWOaqpkhKIXEDhs9ljbo+q4yjdAOqLUKyW8AGNPdDBFkzy4rEKL
         i4QYAZxOKwTqnsZJrX0eyO1jm8cf/qY+OKjqjaRMIngl1/jiwU06vFiIumIBU4UxZoT/
         BSFVwp77f0F7zy/pvFUJtUUnjtF40izB+UGdphzsZfeGMGsGCuOFBVTil/3edmOwex69
         ZNCZ8qLu7/xPkAXiJ3XR6oQxgS3cu1/zAdbRbJWg1ldaQMWwyr1sVTquDlUzcpVku8g8
         4ZBVtncTg3l+X1laJ6z2xtJ/1tfEIEvWd3utuSV2JROGFdD/b9ho6b1Iedolb4HLCXIb
         FpCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797480403; x=1798085203; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        b=UpNbMJNkyRTRZZuBjQCKKJf6rAmYKwS0fzY3/HB/U9DOeTYr/CllHQBjIZLmKOKqX4
         GBe6/15j4vqJFB3v4rOz8RCAX0HMb2UEGTGOcvRxYgevODD4UgPoCn1J5vUf/fcEdrxO
         xKaYrN25bHIY7SP8pXe663guyPPN7cQ+EMU2xBPdYy9FjsBIfZo1RoNNq8wzuL5oN2fN
         XoYYZ6ry6S/qWQroWtKCAoI+ayMDw1/jNn/fTTzBIXIt3dVmEnggu4DnuEdqXWqBNVP/
         SRsIiw6j5VVCxvPeWHczJ9b52Lxxdyhui5r9FsM8scIkZ1e4UvruCgjPKneRNsTbqpkx
         4j9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480403; x=1798085203;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MFZ5g6ePWck4RnftCAKBYaj5N3MJY/Pg8EMG4OP6CPw=;
        b=pt1DIM25vqWTSwdffd1vLXYMg23blI0xhSeipUer1HCHe/ERL4/4LX1Lwfp6OXijTB
         XZrw/TQLBNvV3krYBOBVb7OW2U0to6XnQWA1oy7veTfpx57iqnRJ4/emkLY82ugc2zlW
         NO2VZRpTdvf0v8qoFVgTl4Snz3vQx03MRavrFQPnnPdzHoRmRgeNVgv8t+9whe33WbbS
         81j6zDDvB1vCby/le/bA8py8Adsl4Xt/6xSGCkKG0e1VDCazEAdUmvN98z7SCHNMx/3X
         85/JweuSSbpsYd4BO85JpWMxcQgBnFDjwnLMbE6zpx30G7GlMbYRAm5NWIb1y6yzp/qC
         IqUg==
X-Forwarded-Encrypted: i=1; AL+hErGWvCNx8f06Kj0hqHS9mxiFSOGT4qAiRbuXNLuFhPwtWLB0x09qFv/TI786AOoxeU3rQ8YPFy10cMA0ju7zhs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFmZFdHb45kP1LeRB9dcUynzxxQ7Bi87eYfs6XatStIGQMhpKD
	tEXo6CnZH7cPRgR32nZAG+0cwGNTXnSUVdZmad2Ke3na67ZNdVFPpugPTWehm/29B6my1VtJVIu
	2zMRG7qjBmCq1GSQZKY3PqjRzDGUQDfqstZA77C/3LQ==
X-Gm-Gg: AZFdTZfsvbLEjeqAk+eSqK2wwhNRzwhKtofYoqgXflQq2S9TGVQ8XoXz3GOQVj4u3uH
	WTXxzIJxarei3PSQj188YXZmCu5rGpqsLReyOCe3raKzuN8FGqqnbT6FPlHb4EPWTO+yxeZ/i1T
	0ouxLRFvqZjwTHvM51KofTAugT5pyZSVod8TMME4jfFs0/HBWFWOBNkvhmjg+EvWX53MRAg1MbE
	inpQTp/tnQ+yuwuwbDn8W0OtyDDDSgW2BJM/yRlrpkWdRjZ/wWji4SPp42j5aHzssMBQs8+nxzr
	vhCXbpy6j7qhUNbaFIvq7R2AZVFb/jB+gKTJ9jeQoWxxZltUqXkq3uprNgM12riqnh2zrzqZ/+y
	m+yx37owHRnP8sskkbIZAikqDQeycA27tqb8+nDWrsRXLalYXSeqRU04KxxIpV/UdLEMNuh16ht
	0Wamd5/XXPTzflkFY=
X-Received: by 2002:a17:907:c17:b0:c51:3b09:f7f8 with SMTP id
 a640c23a62f3a-c56a35bcdcemr33209966b.25.1797480402761; Wed, 16 Dec 2026
 20:06:42 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215134256.1953484-2-rmustafin@cloudlinux.com> <179743181455.3136.16247710532776431380@kernel.org>
In-Reply-To: <179743181455.3136.16247710532776431380@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Thu, 17 Dec 2026 11:06:31 +0700
X-Gm-Features: Aa3M54qsGsiRDEBhrW40Co3jtFWmxNWXjVrAtGp1G5AmaB1gWawUY8IRNn2hFrc
Message-ID: <CAG6=z5v6XYZaDaTEY9OdeDfYLycEk1DWn8w74YN=-6X_hxA+bQ@mail.gmail.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add vxlan over xfrm tunnel
 MTU exceeded test
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 9:36 PM <netdev-bot+sashiko@kernel.org> wrote:
> > +     echo -e "$out" | grep -q -E "From fc00:2::2 icmp_seq=.* Packet too big: mtu=1360" || rc=1
>
> Does this grep see the Packet Too Big from the __xfrm6_output() branch
> that the companion fix changes?
> [ ... ]
> The test does reproduce the oops on an unfixed kernel. Could the commit
> message say what the test actually verifies? Alternatively, could the
> test check the PTB produced by the fixed path?

The test sends three oversized packets. Without the fix, the first one
triggers the oops. With the fix, it is dropped in ip6_fragment(), and the
Packet Too Big goes to s1 itself, the source of the vxlan packet. vxlan
does not notify host a on a routed interface, it only updates the MTU of
the route. The second packet exceeds that MTU, so s1 sends a Packet Too
Big to host a. This is the one the grep sees.

So the test verifies that s1 survives the first oversized packet and that
host a then gets the correct MTU.

The IPV6_DONTFRAG half of the fix is not covered, because vxlan does not
set this option on its socket.

Br,
Rustam
