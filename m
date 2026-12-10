Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947063;
	b=tONAdf/bbwT/Bg49PCW2PTPRKymkeiWP3rWYaVLAs9txDKSunGkK3KsuU3v3xQ2N30zn
	 1cdHDxgOsMRegKKQaS0ipZOZggkgUlYaAYfcPjYpmS1ejaLE4dShe/6B/X3uE8fesx0Yz
	 OLk/BdlFwYK1LVeYsVTwLA7Iqpum/HWYdJ/2f1ocos244kyMcKFtyDD3HY4W6aeZJDUr3
	 SOXylC+B8oj/A7BoKMXFrDeEsWBThctbKLO3beb+vcNrU2XXdHwTyy2703s9x+MsUvaya
	 8PVBcH2ZBX/MJ230H/RosV93KpNAPuA9sb5qIKCGs4gGdeCaa6kHBqAvBYE0B3VS9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TKw3tRBn+XPghoIkcNDvqKpc6oJ6+tvqTGFYSOvo18g=;
	b=rSuTeKQIW25+TOVuwg+qCZGwEiXxU4tFtu6lBzVsYbtztj10wWpDaEVzFnzJYtqEvw3p
	 U0D0aVT/mG2gjQCWKhkAxt3IxFyeV9iKINwMLF13+tg+BXnJdkcFdapXEUs1PTzieJPbl
	 jKlhYa/Q4H+m7KG4DeWwFuKF0fUo+LSGpLnU18JYEiPBdpeIUSN4uKOyUQKgTulRonFyj
	 oDiDgCBWh7+OuBbITQGb0XmGM5ZDpdyx3TWO2xBDYr4ViVxLqKDQiAil86o85to36Y29I
	 ey2mHRhLq1FSWmxOCKf2zb/h/Il+tcgq4zQbokEyDQkSwXbzIGF49W2zPVj0tPoocnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w60fXKw3;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93844606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 23:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93844606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w60fXKw3
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so177314241.2
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 15:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796947061; x=1797551861; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TKw3tRBn+XPghoIkcNDvqKpc6oJ6+tvqTGFYSOvo18g=;
        b=w60fXKw3wrE5Du9oO/D9SIP8dQZ15OLgnDuQ1Md50HeYf+lizoYqGS8PqUPaJUKDiG
         3WtIoolpkiKDi+WRk2k2zcYCbbV+IEwOREtzn5+rqrELlkeYv+9/LGzU71kiU0MJFlKR
         18l4KYmEdomHwcVibHSAqJU69Ys0a01cAq+gkRqnM3NtYHlMw4VIwThuf15nxQ6fznCA
         qB9swoPB+QtqA02w7a+gv2r6HB7W/wsmqfeKeTS3Fl6yQ7/H03FutWsYD3DkHbQNGVaD
         1GkjICvJdWRFX+5wwn/P4xnKAUqrP328Mvbx0L9WnnKkDngKRwK985nJ5ijS1FwbBPPY
         VoFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947061; x=1797551861;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKw3tRBn+XPghoIkcNDvqKpc6oJ6+tvqTGFYSOvo18g=;
        b=0jcR5plgj877CjFCbOOZQkpHZxRPAu+yc/tovJgt9O21eQgTDUW7oPAzqfl/EoL07A
         bIpplyiiEfWjjYRP1hi8Qo+FTJK1tlh/6mC/BH/fAKBp56MKKNfvxpNNz8DNwYuqm3m9
         //U9Xju9m3I/p3r2MPwVY0YoA5X/LoV2OqULSIdPOqk4vdSqALDKJwiHS6HjMLci36ab
         9Uu/8sorAOaS+jjIPlskhEdpKYsTrSuwYGr4HUWZB2g6YlkgRgvEuBvTF/4wF9Ls2qPK
         /splQRjQGOy2gI+WNdqkdJTXohHhhNC+Llt4AtYhWkYVyPXIIcpRAXeNGXOPslkNGnmL
         dWMg==
X-Forwarded-Encrypted: i=1; AL+hErFu3ZJuZLsuCe8/QzFxNf8YRiOxpAklaIx0KecX30yxiBIOwP4ypisKqgWlw/9ThOyC4HbWH4Qkcu7iLrT7rUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq9L4QqZSF9C6BYlaVGyhjpc/A04hqtxaoh8DuJupPZNtb2epk
	VcsL7kfyNzBYR/jOlHfY3eXeVqMeMDDqhmXVm4mnEEL3vgQNsQixZIRGuNUtCQ==
X-Gm-Gg: AZFdTZdg+A9jncPwx7WweHzGUSDxVmBXvwA3+VNxae9x3UductxJvZ5i/yEevMgxkbf
	VDhlxd/0Lj+4O+xtjgh6yzp0gxDZuoe8v3ldKWo7e7lLR5IJCwNFcyBkegTFKBrwdKc3Ajr3wEj
	OTLYFMhjFFDoJO6TzwB9/gpnXDbUdyOaxK8ZvVLKB38vHo7bEttcnGlAG90wz90TUAxyJnOvDvg
	8kvWALp7Zuj2tPbwXkZ9MgUOwPGuJ8Z/y86DJapRseBL/sp0OFM+mSoxwgH2Z1kG6W3xsozHjNA
	1P7bNvL4xpeNUmwSamHC4z72QgYzrNXRM1aPkm0xo6jrnvM2S3BuFp73Xbza57PcYOBMEr8tt/1
	PuUYnxc7KqtDQ8i9HMZHJa0MGqv8hl8w9i+r/2MbPLkryrhJJR6Rgjnf0HSD7RQe5IrYU4Ha2B6
	efdqNABgHg9+UTGibX0rT/zZT/4aEG2FxeZfb8lfcK2B+KfzOVvxIwMqbTJVxzKHWfE1hyGcKle
	Cs4Fmbv010lLnFubt5+QwsLX2mZqTPA4vyS03Bdetdq/prKUF9T4qMHeyq9grjMq7m18G2Z4L+a
	k594GLAq7t1ozyzB0pKy8vh4SBO5JudI6Vq+Xj8FgcuySyN1nJJ4htyRuMBbZqv8cX+X2pTJym+
	CcJT+0QpjDiw2HfEWK/DthRa4hV4Sj1pfKw==
X-Received: by 2002:a05:6102:f07:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7db7317a0bdmr724882137.8.1796947061454;
        Thu, 10 Dec 2026 15:57:41 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72a4eec2sm331848137.1.2026.12.10.15.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:57:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:57:36 -0800
Message-Id: <DNHGKHMJSSMH.38N75POKY030K@gmail.com>
Cc: <bpf@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <john.fastabend@gmail.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [RFC PATCH bpf-next 0/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>
In-Reply-To: <CALwH25S-iFDuk7Dm2wcCP+QRZgGfG9fQRypRL3u0gGmEsdx_kw@mail.gmail.com>
References: <20261207212227.1207691-1-priya13swarn@gmail.com> <DNHBXRLEXBDC.2XMLGDQV5B32B@gmail.com> <CALwH25S-iFDuk7Dm2wcCP+QRZgGfG9fQRypRL3u0gGmEsdx_kw@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 01:02 PM Swarn Priya <priya13swarn@gmail.com> wrote:
> I checked the register-allocation dump for the original bounded-loop
> example. CompCert spilled the 32-bit loop counter and placed it next
> to another 32-bit value. The eBPF backend emitted accesses at fp-36
> and fp-40, which share an 8-byte verifier slot. When the verifier lost
> track of the counter on reload, it reported the loop as infinite. In
> our earlier test, moving just the counter to its own aligned slot made
> the program pass verification. I’ll look at giving 32-bit register
> spills their own 8-byte-aligned slots in our backend and measure the
> stack cost.

The stack limit is 2 Kbytes on x86-64 and arm64 now.

I think you hit "infinite loop detected" on an older kernel.
That error is gone in bpf-next.
The verifier adds may_goto to a loop that it cannot bound.

Pls make sure you do all your analysis on bpf-next.
