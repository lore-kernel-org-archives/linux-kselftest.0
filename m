Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869407;
	b=fkcUu0JqLxP+lhgdrOeQ6dWiX/WodHwjMz8afkgcVRZ0zfI1Ti0F/KDPRW42FmXgBiy+
	 UEKTUlFMQ8yRSQYhQHRAob7eqs+/ZsIh4sBirSWFzAUgx7QBcR3+MTsqo4FzjEIWJb+yH
	 QfHk33J2qaP9LRPmK8yrnmQ6puKLPAZqEfop44ouV5hUwYHLQ/pJwsVMVuz/2TSvnLMUc
	 4ohXmiUtxkhhWrxCqaV3NgZtHBKo/4fpEa0357hQv96uLeghk/R0blxoBJ9nPzY2gaVhR
	 ykdfi30KPFTWkHLBBtoVYZH4gB3rjI/tKL7xea7ZfT8EK0iIvVlcNJL2msLreVX0g/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
	b=y+ZD6KMP30wLwBhuFqdo5lg90PjYbDBSNq9MunRtU6lemj8r6cq8yxQGz8YCsLkuERTo
	 8cTdI8PZShD4a4r7wt9y801VB4GZ5DR+sSpXsWoFFh2mNFhGWaYudDK1y+iqmvTjaXsQY
	 hP6FNjBFkiRwy0wl5+hLzjTuKLXcToIoMjwYP7QwRBGMaACDKdlvxzKNJLpWIc8fayzm2
	 9dPCS65S6iE47nQkbD+eQyLOeByU4qv5MJ47cTdWKOOg6zz+Fr9yCIupg61XNJnW6NVCa
	 upIPM2bKb3sbNwMF1h+dXLh3gUQ4Ek2UFiPugox3yjpku4muUl3aMRSefhpC0gxrieA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8417A606A32D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8417A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0414c1062so10896875ad.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869407; x=1797474207; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=CfXYx3UPW7jaUMua71x774VQTIRXDa4u4KhiEMtPOXXVCy+lBPo0nxzTdN+i/s5jo4
         IBcq4szqANYQ4ryuDpNM31FQTLLLCIAB+AbIwEfF2SQAPU6h2IpfE0n2bANhrM5RDtRx
         lFUkl0JOiVz0P+kZMY6vnr291sYt7W5vFtsfntqLCDSpgHNTC7bSygrmu8EkYTqJTZ9n
         SgUKKCb4uPeluvJ8lnzyPYGD+BRz4+tesykzlO2iN00Je5FVP2l1yn5TuVE3oRNflTjV
         +1IH8sWFGTCrWmIbh+fzrBetLNOT0SdsG/j9pta8ylvcAAoplo2NCfO+qqiu+YI8pBiA
         Hqaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869407; x=1797474207;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=F6ttx0vrU0vfh9Ark0HIILETjCPY6Onrthvhf+l9pvA2FwAt610+gSr9Su+VfSREP5
         65XMed35gIxEcZhy+JVRbCWAe952ptWprGwRX42UTM7oTPdDK3G38MjARY67l8rnx2KU
         +n8qRIByGbG0FHuG1DN6yfbPR99QV6NTv0XqaGJtrA0QOzhYa0QtpYDYq2K/fTW7MhN0
         1XcMhEsxSgOJgqdjuQzmo068lsIgGiBY1ELHSn0iE3R+M7qM1X5r1B1fx6gPiwPN4bpO
         mn9r7AA9Y82swE5DepjJjwivEtpRhhain+IlIIwvTW4onfa9EfK6+frXfryd5bz3TyvS
         QLBg==
X-Forwarded-Encrypted: i=1; AL+hErHP9qIZCjTAFnSnNGHxmLSmWKDQR1Pr5RB9lfJbJ3UrBe8CzSLmzbL+TSCm5XOSciPrS/D9CADrAMBBSiKWHhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrYnUXKj6lv3hAC6HaS8j/4wvNDLptML7zhdMWOY9vk2EBbQGB
	UuaLZ+ObL7KuKp5AYP5Nfq3EuVWJms1NFCIeXkYghxXYtimaSOkONtNr
X-Gm-Gg: AZFdTZfgzbioKZoJRDanziBv68PCGA7Qnqwjh3EpixC8Obrs0Lh+XuwQIlPlIanngQD
	IG8UJwHLc470hogWHj3cNZxvXsR9s7wwKPUeLCj/H+2w/0I2y6zn9u8rT8SGA2XtdMLTfPY2gTc
	RPaG+gTXvNNvpDdUxs4oz3CC9ztxAoL94z6ogcWoisQNt454HVxJfDqpfT1rRc5nV6tdVF6X4SQ
	+EkZTF0Fwfz2reLu9CIkC/hw/m90w22oThUTXDKTSb5GyJYlmMuX2B1SZEWOMiDuFZERPNFrRq2
	qQcdWL3rkpFcA0Uk8KRZ90VlURDU7o3fuFDNg61hLvwqgh78Mzaqnib21Mp6PbT2ylVPbB42fFt
	pKbxIJ620/M0V7B6dWcOufsSygzqFE6PIy/gsxCCPJSvkZA/Ll5jHhzHou6GezYLmbNULSvPU2X
	TdJTaFY6riZwdPgtpq2nfYA50EE0Prdm8/lNGnZFpClBHVkvJjZMZkBbrAWde5SpE+GYpE+Y/Qf
	A7eRi0EPn8D4HJPhfWlYfpujKT5/K89CcxB7gVeaZ/SJPXS/7iTteFw/f9ChCxw03kW6qeDHsB3
	HR6grMu/Oh12Ut+0V720pSAarq+9LcxlCExxfUD4OZ/QQTr33GSzgfRqYn4O8zwp7TguqKG8I9b
	aSQ/1qFjN1SscgVFsPAFKGbA8JXhC/W4+Kks=
X-Received: by 2002:a17:902:cecd:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f42c43549bmr44803245ad.48.1796869406684;
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm27787805ad.63.2026.12.09.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:23:25 +0000
Message-Id: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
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
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

In my mind BTF for inline and for globals is for user space debuggers
or in case of inline for libbpf re: Jiri's series.

The kernel doesn't use them.
So I don't buy size concern of combining two together.
2Mbyte or 13Mbyte mmaped is the same thing for user space.

Also if we start forking such inline vs global now it won't scale.
resolve_btfid, sysfs, build system even packaing would need
to be aware of such things.
Then CI test matrix and kconfig multipliers
I'd rather rename vmlinux.inline to .extra of whatever name
and keep adding all future things to it.


>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

idead of encoding file/CU in BTF makes sense to me.

I mainly didn't like datasec because of dedup special cases.
If you feel dedup concerns are overblown, then sure.

but vmlinux.global, vmlinux.macros (I'd love if we could store
#defines into BTF somehow), and all other future BTF extensions
for debugging and for userspace should go into one.

