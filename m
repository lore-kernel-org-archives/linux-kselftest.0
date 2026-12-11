Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006172;
	b=CiOXuOuSMcjxZqnYToATf4Ew0GX/BmC4BlualpMAO6AIL0K+/hezGWMQcNINw4S7vzKB
	 1BupZArNlhCNkEMMAWI7kHC/uTlMProgu6Ni8Bd9mt/F/i/ffCBbi5DTSvZonL3Cus+a0
	 IuuF74GDYFfrN5EUDsDfYJT0Znlv5RBbbScfrzaNeKiMkFr4jL8N4xCe4wo0/R6L9nJE1
	 PbVfIMil6Qtr24oRLljz1/giHj7+j3UsU53b8BeOJ1jGvgWECDqtHSb/6YOV1eYJlM1lr
	 N9BygAFMiE6OlStKLHceFFUHEiUayP+dTgJev47C6AuaGdi0xQ6pmZzkX5LGLxdWSAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
	b=u8jQJ90MQKVt38XrjNFxjkVp8ndS2cDaHHfVfP9ymStDPgZmYEriJpj/USpJ3GiegaCA
	 6YcFOxyYqT1ojk5X6t24n80RskxQRJXP2BLR6bMaigL43In7Yv1bxl+rmPVb/+FDe2j4x
	 bpEcWwtv27hfRUNSk5KDKj6ZlSOFkPjFJMTjCigYk6nlyZRSCK3OWPj4p0xrLcoyyLeY3
	 xEnX2QC34CktwlMrfVV1FhB9ttdWwT+QLhdtV0A/CPepSkVUvH2DnqsJiQL2Vjgl278GJ
	 GpKBGpjHSrprcY3lAbgB082DA/chq/EapZfpZG1WSx6Kb4DLsvwQBKAUrppHMJsi4mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KNeNScbO;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0028606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0028606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KNeNScbO
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso1422974a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 08:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797006170; x=1797610970; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
        b=KNeNScbOXf7s51glcelGujHRFC+46TjX4WYePgREPRvsEz4LNAm0Kwq5pgi0ApkLra
         /bWgd/N/S4EgakvMT3IKfByEaaVDLcIheD9fr6/S0RlYYtcKRyMaUpxTVDsVoCy1zqZ/
         CHIiGjgF2G8UvMkP4bJqOqNRDucsvjBL/NrKKp/rLnArewNdwcvspgtfzVP7uBsEwZCp
         f9yrEsEXI38Shpz1oieOskOh4jw5kEmXOJW5krLx7ZNR3mHM2jev98yAbTPZkkBk0EyW
         Kf8gjenntCZlXeumLb7xl8DWlYEl3OsPHQUNz5E0GNTOFJxyaB/mxrcMS6DeoHnvrT2h
         3rCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006170; x=1797610970;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=28AcI1JmX2TdX2obbvZJN+2hN/bRKumaMKifoMYBYVM=;
        b=e9v1jlQoMkxKit8G8BRbQdZOjFVdrdDakTELiJiq7dhx/lK4U8pD+l27Y4flpmzk3h
         6i00kcxY76hPp9wjOxV5bkLUAZEZeMOqNBV8dvZkb7xEfax0rNkbFMgSxtWnnQFxu+TL
         4i3k4mRF+KCa2GqWpqAgc1PH+RXe4eCaIRTdI++g3VPbz/khFrvUsYrwtPZZSoJdIkoP
         XcjDhColhs5MiMSsOczno2gEbdKtlB95BJoMRFnhISzljvOgx3JoCMsmSOvejSPvjfnO
         NGrOLM1lkNoygR3I6/VmZBFGTS8xn6PXyaRNGwg3cm4Ws0FXHYMLfZPZXXuydovqsQf0
         A3Jw==
X-Forwarded-Encrypted: i=1; AL+hErG09lpvDLS6xE9CqbKwoDJNJjP1pbHW4+5MjUIp/N7Pby1NicV4PhECuoLb2Mztpec+eYLChZ2AQ1y3FK47UAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6l/QVBz2LWpP1WDDB4ZdyjSCcA6vEB4TYY0OCcnhazmz7569R
	ABnbvyo/evBItrKEJvFrcN80e0MfDbxHVM33DVtXbipaBu9R8thyP5wrsV5zCY8ibxk=
X-Gm-Gg: AZFdTZfjiohj11y4HILHlxtbbK98ywpnfkRjgdpTXzfI7sQvEAWgfIYxH6eHb2oguH8
	UqKDY2lVzxGWlgH4oydbxq7e+iMUpcgMrUa/xq5G9zQ8HU6rcbmzHEW/WP3/GU8ew0+PAv5GOaJ
	7KWP7kJQAyHvAlIOM8sVLAh2ntfWJ1Ia1ieI3fjX6W2DYGOXyON9ocFa8Ni2efNIaF6/aBxCfTB
	7Bx8wisohAF1dcZ3Ty/Zbtwb+Tr7l3UutT/XL0mvtEwDzd7GEliAGhrFhu9ZqnzrmNbzlU6JR7g
	s6qs0VXWLtTPIM5PKp045B3uLHevQnqLqk7YcrjUJV1m5D+dRbLik1PYCRaniPnHPhGixjjfyGz
	ZHPYtFuy9BqKuT0pHjvuEIdm1ajh7kM80ZF8JwWk6fOrp0FcG9DSU1GukwNFo9mYmhc0OeTnWiX
	5Kdds+obCfWkO2ujgSKONPN3fpoCa8QA7jl0Lb4URBM6L/cx2V9vJb0kSyzE5AKTnR6eRUG5Du4
	ebnlCOT/xhg+rDwARE9cUqgIB9lGOs/YysTgXHmp6ZIZmDshaB8ubwCbFLNuuwrUMxbISOPfJLl
	AW4a92adCnLQ1YBtujha
X-Received: by 2002:a05:6402:a50e:b0:6bb:d5d7:8c50 with SMTP id 4fb4d7f45d1cf-6c16b16dd36mr1542981a12.7.1797006170233;
        Fri, 11 Dec 2026 08:22:50 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:5067:2432::39b:6d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16094371bsm856712a12.23.2026.12.11.08.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:22:48 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
Cc: "Jiayuan Chen" <jiayuan.chen@linux.dev>,  <bpf@vger.kernel.org>,  "David
 S. Miller" <davem@davemloft.net>,  "Eric Dumazet" <edumazet@kernel.org>,
  "Jakub Kicinski" <kuba@kernel.org>,  "Paolo Abeni" <pabeni@redhat.com>,
  "Willem de Bruijn" <willemb@google.com>,  "Simon Horman"
 <horms@kernel.org>,  "Daniel Borkmann" <daniel@iogearbox.net>,  "Andrii
 Nakryiko" <andrii@kernel.org>,  "Eduard Zingerman" <eddyz87@gmail.com>,
  "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,  "Martin KaFai Lau"
 <martin.lau@linux.dev>,  "Song Liu" <song@kernel.org>,  "Yonghong Song"
 <yonghong.song@linux.dev>,  "Jiri Olsa" <jolsa@kernel.org>,  "Emil
 Tsalapatis" <emil@etsalapatis.com>,  "Ihor Solodrai"
 <ihor.solodrai@linux.dev>,  "Shuah Khan" <shuah@kernel.org>,  "Sechang
 Lim" <rhkrqnwk98@gmail.com>,  "Michal Luczaj" <mhal@rbox.co>,  "Mattia
 Meleleo" <mattia.meleleo@coralogix.com>,  "Kuniyuki Iwashima"
 <kuniyu@google.com>,  <linux-kernel@vger.kernel.org>,
  <netdev@vger.kernel.org>,  <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
In-Reply-To: <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> (Alexei Starovoitov's
	message of "Thu, 10 Dec 2026 12:37:11 -0800")
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
	<DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Fri, 11 Dec 2026 17:22:47 +0100
Message-ID: <87fqw3vlbc.fsf@cloudflare.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10, 2026 at 12:37 PM -08, Alexei Starovoitov wrote:
> I think the maps have to stay. sk_lookup progs have no other way to pick
> a socket for bpf_sk_assign().

sk_lookup users also have the option of reuseport_sockarray, but there
are a couple feature gaps:

1. reuseport_sockarray doesn't allow single socket to be linked to more
than one sockarray at a time,
2. there's not hashmap variant.
