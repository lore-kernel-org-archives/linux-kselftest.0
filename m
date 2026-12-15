Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358130;
	b=aJ2ZouKxKyTcByKTBn3gu5PDjmzwN2ipfdrGD0shenfp0xVCee+Z8yid4AGrbhlNszII
	 it3tUkOPlXTSLQkmHuWoGjDsah9mqql76XNXu2okZWJdjf+ErEBECScKjsiuMz6N0q9Fj
	 aIsKd/So8QotG8qnyotuDvHYLhToyBI1s6oK6eE5uSCuEIBwZ3pDIpJWtFRtVDSZd/C4+
	 gt6fuxuTWRJTTuZ1bkto14Fu3cxlIqA9iFRGdDjOFkoYFSvZ72cJl4VwVj13LFC//Phy4
	 RJE+bBrfc2Xt7FUfjJfhc4GAJvbRiNcxO8dJKaLKyltHaDsRA79dAo51OcSJ3B6kbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
	b=ojWCFPG1Na5AMVYjuKgnhJhBKnuZV1Xq92z6bO40VIWmvfsfnvojkjt3lQOd2G4xAjjb
	 sPHnLMvg0rT8jageTeR5ose22o92kWAAhL6IdsluGHKuuqNG+FEed87tfrIV/6yKKYSA5
	 xkRK2PEWsDXfVnBww0B+rK7eh8135gYokos5XXkodYO/tdB4Zj5HatnXcwaPowjeQVKU2
	 eGPbaXOW4DrtQ0eVm/GHEWV5NSG0KOUMrJm4iHUxSdL5IvyhHyIpnQwNgXnks5JMgHIdZ
	 DuHcg/pdrGwlvqkcXYdvIBW5KXrz952dFUTiBf73fXmCZ4tsj6hT69JzGLY/38Gy4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="k6JX/y8t";
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6B8606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 18:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF6B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k6JX/y8t
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4b28d7c729fso665668b6e.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 10:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797358129; x=1797962929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
        b=k6JX/y8tDLKDnJa2v8CwuOfvq2P3E0T1P4krou/YetPEDzd8eWC/Yv7FnMyZPYyFHv
         m9UKz18kQKfcyWdoCDk/c8dHGbAGttIArXtPK2sEGf77vJefQkKHqy9lGeTOpziNVuPq
         QqQqAnbDp2IpkFsJQXLPgayELaXORYGZLKOWf4NGPiXFaskSkyi3uGzPduvoUbtouhBf
         GaGKYthALKaTTjBIt4q2BsnBpiVLTLtaunBsjko5nw5xGXsiFNAGlkoc8lODKyJGHz76
         Pb+hX1BvlahwhnbKJQvcOnQTVO8BxwIH5TcPFOUnqRXrNohMmBEC5TwarGaea+l46BfW
         c8Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358129; x=1797962929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hqvh2RDzVFbw6ebWcmpyU1qlZny1xHp+RJ/tV/R66c=;
        b=B9n+j2lqFzm86zE/IlA3WXv34K2zJ9OezLdNigvuAmBhvSn6HbDYfpNJ4Z9J71zZAh
         wghKLNihtdddqeAylIo8tMNc7HlCgnTRfFzPUfppjklutQqNNJFw5YHFFTHq5puTFVe8
         BJrf5KvrY/V/Q3rpMdngUYItgFMpQvzU6yWnj9U8QiP/17jUqOsER+j9RQdqtYC8p1KU
         u8L6d0ug26TEaZ5ULFMOZlUfHdMvh+YlOCy/40kt13kLvZRIJN3Rq43AI08IXINXCrjo
         OsqOJzo7Ju1iWSOoPq2G5GZiumim0099wnz3SffB6Eie7cRPJyhpJHI0JoF262UMysAz
         pi/g==
X-Forwarded-Encrypted: i=1; AL+hErFJhwIPaYYrOQXGPnMtkvqEbt0l6g+ggix/GUNWgRjMOvqfuPemSP4COUbw9piNTKdSXCmLcAfV7WUi11fJdek=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MgobwN9PsbwFRFGW18hyE7ws23XPIkChGdueuudlZo+dW8GEF
	8TxbzgUHVnMqkpRKaatudoPGzp3QkKmzWpyWMMK7UCLxDSw2aagqXwi6FvNYAVQF9ko=
X-Gm-Gg: AZFdTZf9Hd2H5onNX7LXIbIKMocGgFeAYWV9qA0zI4qv8sz4tmvArS++v+J4ALxXYzU
	dgTK4x7UT8mdrP3n0JgW2wEkf32huHBXU1JScDnQtYPH6aeZEWJjpe0F7rHV52ZYkCbfJcgqylm
	MsKeVkr4jrdS/9ROgt4t1lg5pfzmHRNnZ4OMpVcFfUwVKrVCAvXosLd/qGJGxrEwel07d6Wxtl/
	xMvyOaY7EzyrXGGuIkqcWpAseIgdjaxJU5Wn/1whXh/+AxKBYdm0mF/2w/K+KXeraufKneMyxBe
	gkY3mhig0TXIVU6GKfAWuqWS9huyYwuNIPlJV/zEazCLniclg6rFWUQuGRxYZ5MkEe6ngMYRDwv
	WtJiG+Z+YoNjpnohUNWJRkRrSUJ8VdlEOAXJnvrU7EnDkmOimPgqI6+y+YD0qby8sdGLokSP+Fs
	VY258ST81T2eufyQ67oIWNRw0BYITDmUUNaU2zX+frnigbzscfJgOk7mLRTG6hidK4Oql8wlSQ6
	YKHcgb8HEP7fjPyAASVXA42AYuAp45fqvfDk/9ANZtXUcPX1ogJJCbMo5khkXxtq6UGwKqHfBdJ
	k5Jl4uz45DferiTYMvDy/HTmne3P5cEsFQnJAdWov5NsOe+1Fa9Ebmba9BJSLhn3sIm/r/xkJng
	9esddsS3jgtF9Hp71nSF7Y1q1IXj3zCTlMReu38g75aE2i30=
X-Received: by 2002:a05:6808:15a2:b0:571:7119:5855 with SMTP id 5614622812f47-581e55a66ffmr400070b6e.52.1797358128753;
        Tue, 15 Dec 2026 10:08:48 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf5bf7sm1809018b6e.4.2026.12.15.10.08.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:08:47 -0800 (PST)
Message-ID: <073c2988-34b1-42df-945b-e5ef9ffa7cea@kernel.dk>
Date: Tue, 15 Dec 2026 11:08:45 -0700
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
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: brauner@kernel.org, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <90b914fa-663f-4e37-a318-0e4cb027cd59@kernel.dk>
 <31B04909-7120-4FF9-B791-182E27D1F9C2@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <31B04909-7120-4FF9-B791-182E27D1F9C2@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 10:49 AM, Bradley Morgan wrote:
> On 15 December 2026 16:00:54 GMT, Jens Axboe <axboe@kernel.dk> wrote:
>> On 12/15/26 3:19 AM, Bradley Morgan wrote:
>>> Thank you, so so so sooo much for trying my series and deciding io_uring
>>> should be the home, I have one short question tho, what about rusage?
>> Have
>>> you tested/accounted for that? Since it seems you've got a better rig(s)
>>> then me :)
>>
>> It supports rusage, but if you want that with your waitid with
>> multishot, you need to use provided buffers for it to have a space to
>> attach it. multishot works with a CQE32/CQE_MIXED ring as well, but then
>> you don't get rusage. So yes, it's all there.
> 
> That kills one of my concerns, but what about sync callers with no ring?
> (Edge case, but let's look)

They get what we have now, obviously. Or setup a ring and there you go.

-- 
Jens Axboe

