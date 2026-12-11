Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014617;
	b=zk1pWHE1JJfsCn++oOpar42ysYlXuT7/o2WXqDXZMaKFm2WgISBOLqr/LEDkv6i1vnSC
	 MnZzeKmd8pfVPmqVkq9tgwaoUkYh0xjeqmU8dlwgUlhtPuCOUHK1qXaveO0TI+H0rNljy
	 39wpryV6F72HvW+muG37q2nQenzcmP/VXA2zF8q/aRrqiEaGU0Gjdk9eQI3zJY7K0Mc8v
	 tj82cr+HHbZASv3E7LVFXAAKkMp/2u2QDcPEBaz5NzkS7A0MB5ouTzmP6AZTWKUAJtgz0
	 1C6R3bY95Id39B0Nb+JzBHfepP7kQgPsWKEHb9k7MU55Z/p1/rScuYaC6it36s5m/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
	b=ers5p+d0+Ys5lu0XL5QyPxpOL3S1S93wypRXgen4ZZVSPNYLgOzJjNArJ5n8jlpgUcW7
	 rsgG1FMTW00k8/OlODmGmQ4oBF6XVVZnDxhPStDFHAKaAtyuiQkXBiUS9vrb+IHVw5w7n
	 6857BtdP9BV8n9tGFMlvGuTpK3X3+g9+8txu6gjCZtp6XFFfLN6FIJCN9kc1exWrSoBFi
	 NkCespubKJvYgHQA0Jikwjwa5sCsQT+cqCmmoRM8rWfN9dgVx1ZkvEai+li8EZ3KpAGEk
	 39zIki29TVw627I/VGYRNINkTVOBFT7L0SnoWeuXA6V63/pC5pFTkChdi99lT82c67g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFAC606A685
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFAC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7d2da166818so779738137.0
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014616; x=1797619416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=lqPm1e1dWYdAHT93V0CcvZjnTgS6J44qtp7ctZ+ZWGWrV65k3KqKLePiHXRSha/8uw
         UZ6IsBbVeF1eI2Vs3vdchceSvCtwGjpWzgBHFjBIt+MVTF4BKdw7cb2jeRuDpC02/EsM
         CuuROQyvtuZWGntZqyE7xdfhonqhLUegiSZKbtTlczgCBPblEjCbX9Xn3ULxK80mrQW5
         Zmmi0QyFcWmcAezP2QyiT+P4LBRMsebTz3Vqfb1a9kTbNqWCgRW90IcnSQNfbfsYlKRj
         7mszKz//ONBUO1dHHjKANb16v4pzzZfY+zXwGVLK6fRVH8hbDxHdZOhL6dzirCPDM3DD
         In1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014616; x=1797619416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=vnRHm+ECnR2Vvk5h98rBZKMYfivzjzwiCeQ98SpIM6DFhjDM/9NfQ8fStATm4H0XCu
         ROYV7XJSLW2YVLBuQQBM3LpdZA6/DBRk81/ZMIKvVZUmOq4rU3cSngjQawmDIivx4G5G
         TwdYtcw7KZfOngVfWzRlanPPt3HMR1iDcmt6B1Bmojl21aWUOrSw1JQ6vBPgV/jQ6QEh
         z23bfViU1u2+Hct2ia2ic9Th2v3bT6YgTNi2ILeSr0MZc6ytSqIzL+6Z7NJkCr+/RGox
         suPG3L37N/9cMGuDgvhwZt0SjtzqvXEWx1vDV40qm/DypEFjfEMig6v2vrplLhgp9o5e
         XFuw==
X-Forwarded-Encrypted: i=1; AL+hErFOPc+xx6YEnutAsjAaorbgqKzNmYvI4AKxs5rGgAR222OemIVmaAX2daVlP5evqVzH3A4sS8Ggk8/QoDYXRDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7O7zUGq3KaVGltw+bdpAbKhUhgtMtBbbd7DU90IO8Keq/WtZc
	pwuQO7UWylDSwJWSscCKITmDGy73kKLcKEjUvmPcPca/+Vv/yix1zrU3
X-Gm-Gg: AZFdTZenKG8Q70Tl+w2Kga6jVE5HX6svEDJugfIsGO/sOKA+9h5Ic1OFbiIlg8LWO1+
	Dg0FIYO9HVr85nG5cTwUhF9klO4bCkApZHY7EjVJRRI3DSJ39bLF1C0NrE/SJbx5Ya3GIotjPCH
	Dfoni2APDnGDxxLoj8gwtS+JMcAc9N80cLJzS+3CFC9+WhgfWG1v3k85aAAnDbh8ig2gZkaaIuF
	9zxVjlzCFi0qC/z9WjQiiZHS6FQPBeZAj3DICbkKt+UbG9o9m49jRfTM5ahHuKaR/pcE45mMHxT
	LDxvBdj7fbd/MlHWXVQ0p17o7hFru9ItGKjcbANBYwZKrgXK7ctToy1Ua95LOBcVHfdQ6KHsOsq
	fBD4vhe1K1ttaPQuPKeZBOoxJg41O71ZgQI6Qg2AbApzseUIDIRdZNn1bsmVe0r1Ep31c2fu1+k
	Uhph0hp0ZRp0E9xTQFTm8qnUSXhSkJmBTHBb6QjoSeoqjQf+yz+DK1I9dy95zIfaD0eD2k3faua
	rIEAb7CW/Dv2Xr/xvL7c1S5oycySTGmcxLz3N601XVAlmjorDXwY8ZOY7ASr0YpI/oZaBxHjbXZ
	HZEiNIQckiMAJQuPcFRcFQbPbQ5bSMWivhgqoAuW7EmeooC+bO1vhQX80dfn98Zhhq9O/9fVqgV
	wtXS4lF3bl0RgfVBl2TzOM/4othoLzig3KA==
X-Received: by 2002:a05:6102:4414:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7db732960d6mr2983403137.26.1797014615386;
        Fri, 11 Dec 2026 10:43:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d148762sm1314599241.1.2026.12.11.10.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:43:34 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:43:33 -0800
Message-Id: <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 10:23 AM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> Seems like Omar and Stephen would really benefit from having ability
> to have global variables embedded, while keeping much larger "tracing
> extras" BTF separately, so that's just another vote for a separation.

I see. so the main use case is to keep global vars in vmcore memory.
Fine, but then there is no need for separate .ko, ELF section
and sysfs file.
Just add them to base BTF under bool kconfig?
bpf progs will be able to use them via typed __ksym.
That would be a plus.

If we go with separate ko then it can still be one 12M ko
with global and inlines and kdump service will load it
at boot.
I'd think for drgn run in kdump the inline func info will also
be useful to stack traces at least.

