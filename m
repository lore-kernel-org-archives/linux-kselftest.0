Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336447;
	b=jdRNsMjYhZXW+hRhHM09xPs9s1oNn+XCF230slopnG2Szmc0m2ypXyo/BUq8LvPAA4SW
	 F+RjveMBF03k0GlWkLaftP3iJQ1lyyHPljqWr1LeqeorR9iRYvdExezbRYJE/CcT77OZi
	 NWxVQf+dUwZNw3KDWW7d/0s7qbPvmAccYCdngcQZMFD6VvtdhsuoAacX1H/rZSC/OtMPJ
	 n/MhK1Sd8XspyTUqnO/HH0I8XLJ4oIJL78VDdhRrTAYqi81TvBcjLhhepiKyWMNeRDHHj
	 9NXF23PNTneyy0rWDSwmbftDr0yuP602rXmzC9Rk4AdwZPyoVeo2RUntfmhyHOe9EbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
	b=0O5mTUW5qbQneBzrJWkoZhwwJlDHw4VpIQA0WzfuYxsT6bzoayHoqwzcOxU9ML7YVkgC
	 +kal7dU/5UbJ5pJOrR44VFp2QtZuJmFBafLeUquiXGQ2Jw5T6jexvLHcLdbNjv0qbNC6t
	 kYHYio5uvEafIcaetseJcMSqxcE4uHs9AfMVC1mayNQC7N1FPSvWDGWUNLRRUaCjRWyet
	 snbV1nSGwKwl21aRpXzCurlePL25uXSbyklaUF5u53xIOKQWQHH0ezO/gFfvIeWytFSM3
	 IUwHWRZqjb+46jTmRJZPab/yK8LnBCMfFtXHWCdYuhCGs7aRatORObgYcTnUuo2r/Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2943606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2943606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f037bc348dso5253495ad.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 04:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797336446; x=1797941246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=juxai4V1NXRiDvUAxt4vZE4mEtgtvZZszhpzOIXtpwixCtKnSY6pKmYjQBGyJ9F83O
         YOUreuApzmmfUed7FRNfb+OifijNOPbSY0/WQJjae7Otu2xmcCQt0xEh2D/5lA1XBlIb
         JSwRHs1AyGJaLCVcxgMTnzvp99Wqh41WGIkJIEdbLUSBfLPVVXBJr6n3PtR7rOEsc7zS
         r4eKwi1sZ3KgHrTw4/cwov5CAmilMXYYS4Cv6Edu8+wfK3PvpXLJcKVoETbDqFdU1jhh
         zS5z7aXMdbVViIYq6dttDhYqBDTDb1UoEeCzahztkmih/OPSQb402cNo6YJfKuoBaEk7
         YFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336446; x=1797941246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=2kavkHaFuxGJLi+JjIYUDw/6z63Xnv2zKWSF8KOhfvcbtuZ87X/LL3d4dezb6fxcHN
         FoulZyvtkWFrEz/KKhuKt3QFEPu+Pti1YSUBKJZXyruGc9eEVBsRUPudK6ggGIk6QXNk
         /8FzU13ajMjBmXF12g4teqOejURrtCgZehuhG/gXpfaBtSYAoF2nT6t8Cos2y4zJbxr+
         B1dwj3eaxW5WYJ9C8kZCvnfw1LNkO6s4GLiaVdvKOATFuORHJtP+6F9dulu+toQiqK/o
         04QS1nGtUW6QJciKNRHnaZX+RtDep3HPtJcQzBhfz9yITCtOFV7NV2DfawRO0b8xnknp
         vkbg==
X-Forwarded-Encrypted: i=1; AL+hErGVyp7TjZlwFAGtnaszJi+KRCrpK14Me9L3wgNNlFnQXGKlKgvTEJazvAvPjSC/lCIn+FN9O8n3I1BBF45vAZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEto10Gtrmsph4CBgdgxMIXdxuwpigVz6mZOshprm0xrFjqTSBc
	8aOhx1zX7NpNSHdXnTorOs8TaxMY5F0kYoxWMghhnAISLCMZkGFOqYSFEsa0AbmU8/w=
X-Gm-Gg: AZFdTZdMG2X3EuK437RiiueICtlXviknZTHu2NB8384/s55WGLUHB8nndH5iiL3hCYZ
	dKyBPnMT/i29QAVx6HYAJgReMkjz/30HgoGDGqpxd8SYSOcboNKz036KrJIcGLBbmwZuwYLgicu
	mJTTSiSoZA6w1PX0xqGM3y4ps1RsJLYsq/nIzfseXDFSQZbex6C9q2w3cRPvA4jWNYDkq+w+KwZ
	sK1T9auHGrPKBSTRwyhAPymlEAGuK01ncYxvT8gags4UUVzwMy/pNVsYr7nAQWQvULPOrJGfe6U
	E7zQf0rQYLPkJ3hJ12zUgm3JyClb5PpN/P9ofWW13czTlVhC6/uKgIdRr5/gCjag4eORyB/nmTL
	ygZv0msHvbbwhM5GVLmtD2n8TB7yrxG0s+VB+L9AhGW0bel4rjdmE+wxZ5z6rxZMThPU7/9Z0yZ
	SJ4upm23AEB8O2fGc+7dkQyKid6Q9nMKA07L1ZI7E0vYKRWIp+YdEPRloqHI9cRtXYuxaJXBMrE
	jOA28y+giYM3VhrJLU8IavppSwP0ialOCMKxtlIidle6CPt60J0UTpbDDL2icHlX/uIjDa84a6M
	3Y+Z9QE20xY3vNpzslFKkHORPGzP6zvSeBxEZ84w70flSrXKe5hpCoStthRy+ls3JgpPmlvOy8r
	vjsMKsV1fT4wsoSKPY7+4MU1usjkrTa5+pdEykF+lp97BDXRh
X-Received: by 2002:a17:903:3245:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f504803b67mr19050295ad.34.1797336445941;
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2d55asm17205835ad.25.2026.12.15.04.07.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Message-ID: <e9363a74-b2f0-435f-bf07-0edd9d0f0b0a@kernel.dk>
Date: Tue, 15 Dec 2026 05:07:23 -0700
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
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:39 AM, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 04:56:24PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> I've applied these now, thanks!  Let's see if testing has any problems,
> and if you want to address the sashiko comments, feel free to send
> follow-on patches.

Thanks! I'll go over the emails and see if anything warrants a followup
fix, and if so, send that out.

-- 
Jens Axboe
