Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679570;
	b=VZIs7JY5GWip6LP253zhb2p227inuIBTkjCN7J/Zd2265SrAjKgXhCJN+boOA+09/RrH
	 nc677+syVmDZ7gGsfJLeXcMLapDy8hE8XiWqVzMzWljI/hpxM2Hxr7mb52gnrT99DyXze
	 CiG0FOLBLrOABV+DEqjT1CcLSnn1Vldn2dns5n64z3QATQPNURQsj1oi1IRDKtdU0Xu3x
	 zHiHn260guS/fxttz5Rg3dUQ78q1KoWFCNzhn1K6QEA1nCZ0VulQutP8mW2j8SQCck2ST
	 w4HbZJ2YlH/YHfEwoGf6MqDxksb1WvJl0bGpDx+5ZdFypV74NTWQjaYU74FHadtWguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
	b=Ezvp/48rafRqZq40EDKm/O+NzkVYcgb8HXAbFHZDdT1agxfBeozxbdUfhol8jFy52h5Z
	 o+o1lKyd1vBkNPpsky59umQS4S6FvpiqwqB4TUdAwmUD15xzf9PycRmXTI39v9QEWfBV7
	 uCbMU7kGz+zz+V4ogiSs040qXuwGy/cUg9T/LWEKB1AkFj2tqUYSb52kGZ6xsUmndekzY
	 nXilm6EY9/TOB9Zs/0gcKg6n1oYJZxmBL7wY/lpBNVlaWCsm8I+aUm4v1F/zgISqCOEPG
	 yS34Lo8R7fV0aLLPYHuXFPfVXpCyLCWEKe3o3v8CIddEU+b38SU6gO+tCaRLJbC1Fww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="E/scKGVl";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D76C606A333
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 11:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D76C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E/scKGVl
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso81780a12.1
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 03:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679568; x=1798284368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
        b=E/scKGVlk58eZ82j8ZXtxTzjdyENKnNgaRdrCGS8kbuAbbu3bthckbv4fAZhRh+bKa
         c/aG/nCVWwvi3sX28L5RVdVt1cCK4By8Oqjtb+8wtHvpBQqWLQRUt/BQ/hSntv3bb2wD
         1FEF6koOECVB9C/iMB6FAbtaj9pW93whFYFuWE6iW//fwdsKlfRgyLEWewPsTjtmkHeV
         4DZGyISanIR+zW2maIfTjPx0uATiPfyZl2QL9km7akh3bkK4uBEfTD2FYQbufK28+aT9
         OMvw8ar44NHK1EHqQOCbA56HhaZAxD2aJHHgeGYzkFD5cOuZg3noctFuuIq2x3o0aajj
         ZesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679568; x=1798284368;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
        b=HFQxe0uyEfghMN6pTto/vU2o/jbD80jgqMUKgn3Cr5Bvi1dVayqQdFHU4qUFs4yBNL
         thCqiKU3XilL/obsTZuDpyvC0FJIfWQnjiXs21acjxa67BQRZKF3FBc7HtAyUxxEwWJA
         ZcAD46RI/ZaB4iPGG7Q4eTM70GwZCZ2QfwoRP8mkj3WLtMcfB8efekJkw4a26UHevrPX
         wgaYmIkNCFt5Ps8bm5eGrujlVokZBdH+PadG3hXK4HcMYe0fQe7BwdluX7reLjUjKJbG
         2vQh3J0EMRxat//h4j57ZBW4Buj0idm7NxtYzL+G8Fb4pcXMJ3S7z0wWjGMWgPxapT4p
         pxsQ==
X-Forwarded-Encrypted: i=1; AL+hErHd4L/JIrooBXTbk7NsV4FpLduwAkC084oaoKvTiQNJAdQ26aGN11jH82lB1bgbenLxF72wYPRuRmQNZ+CT4cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uER9PIDd2Fj9eQf9kqLqbziYl05AelrYIpi0Zk1f5pO+BwHwDAJ
	NZ4mwdvk4JoVBdkUj/ElBh5OnzyADPM3t5vsqZp0MihSN8jd+Rh9+cbILJ9jnnCGcA==
X-Gm-Gg: AZFdTZfuYhtuGvcjFNy6in5O0EJPWN0ddOahAl06JJZPQfAvzBL5TufEE0nugCFRCyz
	k8qB0QHikqokj5lCEe3GtFVMV05jcDrKo9RW6pMIKFNNwCKNIJwdBjAJew4uLtrBknZcVqiTEoQ
	6egUJMbaOSLEu9zXTnurUWC3SaSJUfDNZlHE0SspG4sfqyydmGfMbwz7UzksTqQUgWncRdipxgn
	QxCXycac/RTGYKDW9yaZ3oC5oDxo8LkiB6bEWiFqeIvLvCpa43MM0OaD3k5enw0DQrsRBjaiJBX
	J82WzXdZrAncXPdlJh1bH4JIFKr1O0E2YmR8waydMHBlH9xeaTO08rng2pJ6a4LiX8JEnw1UtsJ
	oZTBopFwBgbfOdbcxxCeaVDHaolc79sDXwCp57xlKYSoMFN+rd6y9Cat37Mcc3mfs4XCTAvA1z3
	6AB7ks8kmFy1y7nQ+Q78iOOEz2XOhL2wDdwfRxNFcPudDoWOTAVRLoeu+QgHw/SqkIWHsJOeat/
	+4Kv8g5oSQz9WRkAKvsOPFIjkVOYHJzwZt98ggmzUAHDIo7LgVMD2UaMxFT/ZNqCT/pwD0xh6mI
	oFag/V39HyPbha6cbvb8I35tytH44PWP/2/C8JTWyrpZIEl9B9Ljgz+ePvtMBDISJDboL8r7tb+
	/XDtGkpOR435CwFNE/oh/IWsyEof1mXRMkNCpFvySeSFRgpdFwMy/sRjIuEB5vYMXsf+cwCZ4Oi
	8iNITH8dFSHcsdHlnZ1XcLKsBfYLfyWC9jtReSmg8XbPTVhPkwVeYFXPZ+Y8i91gXkNzokkpjgd
	yXDtDiHIEGgTl5MxcEXCxVYTWbmQ5+Tl2e7UJkkHtxYl817ojckDbU0JrU9Jsk9e+SzcN9szoP8
	qmiQIMQ9nN2bz02gWocq2fpVoXnUCTNF1w==
X-Received: by 2002:a05:6402:4510:b0:6ba:6fc6:b27 with SMTP id 4fb4d7f45d1cf-6ce6439d32emr593156a12.16.1797679568034;
        Sat, 19 Dec 2026 03:26:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267a5sm342035a12.21.2026.12.19.03.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:26:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: alexei.starovoitov@gmail.com
Cc: bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel GSO in bpf_lwt_push_encap()
Date: Sat, 19 Dec 2026 12:26:07 +0100
Message-ID: <20261219112607.2588251-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
References: <20261218184532.1340667-1-julius@bairaktaris.de> <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri Dec 18, 2026 at 8:58 PM PST, Alexei Starovoitov wrote:
> Unless you tell me how you're using lwt_bpf in production
> and actually hit these issues... AI slop is going to be ignored.

I don't run lwt_bpf in production and did not hit these on a
deployment. 1/3 came out of a review of another series of mine, 2/3
out of testing GSO of forwarded tunnel packets in QEMU; the selftest in
3/3 is the only reproducer.

The bot reviews also show that 2/3 is wrong for fraglist GRO packets,
whose inner transport header is never set, so please drop the series.
I won't resend it without a user who needs it.

Julius
