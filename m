Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397219;
	b=vZpvRW0O/YN52etK+KJGaWW4zNQEMD0k52NH7ryIERKymNVvXSTW0LkCc03rasa0OVXi
	 8w6s+9NHzecTJFqQ/WolSl32OYISZ/lfFlJg3dBmsYj5aBDzjz6m2zNkxNRj895z4ZGKX
	 My3pxX178Ep8EBwu6aRuAadD7W65Ffj75YQ9bVIDV7XX8DXwC7GviYMJA93nBbQgATAnb
	 m5JozXOWEpKIjxLjhk51jr2Vk6YrYBCxaossuLW8R0wzq655VIr/54ZkkSRBB3ecYG6/F
	 ybr6xzRGD9ody2h6lSt9L0IoqI7gNB2T0RIVkh1f6jPvlSsegE0c35yOOX6S6HnR5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
	b=frWH3UBZMvprqPhqQHDRepKt7Ysd2wY4JzJAsg7WlK8j9ERS7lMrOqeA5rTRi0UssgT3
	 OBVuIFRKpTdikuaG4cgXaf6DFRFALkD/ahPQN1vDk8H8TRBewWzDMqHlOdVKjpaaVfq4w
	 ltWNJhBS4gFVbwG69X0KXHRGfcsE7bXDeMAFuPQ8chZ6pH+XtieZL1kkI5dOBfzWeBK/l
	 7Ea+1wGNVVlxs7vUdotbPOf5ivBj2BHXqZp0o8ZTDi3tQcRLBf/wHuCr8HsOaw/gGeDJh
	 Q44DI/ezbDc9EkHlJyV8kT34dwTrEHF7W35Du2yNWg9TlSDFvsGckoUs2YS0LYxDlMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679ED606A327
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 05:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f039516555so479183e0c.2
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 21:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397218; x=1798002018; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=hZ2txz7ssUGDxfNsebWB55qH6uelE3Pr9UTivW6+KVHAcDdluitCVFbr6C4b9OzXns
         ir01wZwajVLgio8hYV8cVXKqDRBIo5fUDd9RekoHjOt7TJSVP0+PoO61KE/FzyKMUdl+
         r9hod+RB1gXhCJVmEivR9FMgce0UJ7Y9gAL/XJuA3wmn8iEBadWYK3YL4+B6DTX+zIct
         Av5KGu7xqmI2vBz9P8oePeuSmG0GxjHKxT7f7uKenJyaMew/R8XkikiN6ge0qK42MVs6
         2Yts77iOnoqUAWLyhJRTgjyulI8RYcvXTSEIgd/xEqPDrgwYfYfMtDFfrmpxoidi/8rh
         9TlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397218; x=1798002018;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=hfTRqXPKX588eb6VanoQhVotoykKv42WeUs9PpEZWCGmfOymBxYUXEzJ9LRXyn4lFP
         ZIWlNNoFWhpCz6564U+GOUSdkdK4pFYyWEKtfSrxB4ZobX+s5dG4XHzXE5HBM69faGbQ
         WpWFeSwl0JqsnyMScScjQcvP+W1KekvRguQEO2qfiGJSa52fykQLk78g2xd0PWq4IYGx
         qFIT9RlghF6WeIg37pnL/74RkWbJCmEgeKXl0ezY6nWWUjms07O8BVOv4Q1S0tDPbIBJ
         tlDL2YuquBbOFiiiXd92swLVIzwkFDo8mu8lSTTasBTI1MUDrY2bHsw3uCpME3JYcZnP
         ZeaA==
X-Forwarded-Encrypted: i=1; AL+hErFHPjXXpamr1pWGLF1ioSRl3DoHdmAsRyytTCb4jpZ3dRL9q72Eeywg3NgRz3GrLYM06+29BaoMZudWNfdUogE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiOlsRJIu8KtT89W3x1rq2608D/8yCesDMI+NaJZtDHzeSN7nA
	1rgqI0wJQI9IJ8L3E05VmexFZFJFt1Afh4gIkazkSFypiScEp18G41Kd
X-Gm-Gg: AZFdTZcEAtNaeCjUUp/iK0u8td/gaLcIV/iMnxyKwHvMEDUAmgPyP5G09NvfFRzZGU6
	YU9N73+J/dFUb7H81IELP2Lyi8PCennG27S0mYoXoh+Ui7FB9339zDb7xvOOa10cUM3O2JfzBIk
	U756tK/UCRe175SthQ4TiMtCuvMKo/dDy04y1sRIaZAynZygoUYTZtTHjU+bpNinIieM4cZSltD
	nUg7swJk2CP8xScsGMNZmYedmviY2xTohJtwX4QJ3LgyR65OUSzi1UfDeAgdRIikbx1uGqNy7f1
	jX+hCor5HNWEP/xU0Bfxt6edWTDxUWKoU32ssaK96KaLSTo9kaEd1hAVw/3R2Sx9e/EuGKMgs2t
	Xmao+2kJkOqQrz+Phgc0sidvCeTy1i2IbbMSMPePsdiCyqn4Ee7dnBeVnYQG1Vp1/7DMgQoXMbQ
	CDikD7UjrphWKYftQWpR3RB00jNy58nLyXPee15PfsqBcdqr1cdZOfldGR8nfLvB5iZxlbDelCT
	gs8DKnLo+nRDJ9wOFmuR28NkanVKdKopY8ENUCLA68LDBS082onMwavVBf6nwb9LjR7aLK8kgPg
	jvRcSA6LMb6cRI7SO863cOJPYtKiVh19l+mQJE48hQKTAkDgzTlBUmUAmPK8A5syZ+gAYL/9aRC
	EBZ+gVHAmvK5oWu2j2FGTsIvQhsJr3Ws4DSaOu43qdC2BFQDegS2iC1wt
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr361969e0c.22.1797397217841;
        Tue, 15 Dec 2026 21:00:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm519517e0c.6.2026.12.15.21.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:59:15 -0800
Message-Id: <DNLW468JDIFA.1WY25HFR76SKA@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
In-Reply-To: <8733ry3tz5.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com> <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com> <8733ry3tz5.fsf@oracle.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 05:16 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> That sounds good to me. To sum up what I'll do for v2:
> - Put globals into main BTF, with a boolean Kconfig default n.
> - Drop DATASEC from the main BTF.

All makes sense to me.
Just double checking that you're not removing
.data..percpu DATASEC.
Only dropping your new DATASEC.

Send it to the list asap. The merge window is days away.
