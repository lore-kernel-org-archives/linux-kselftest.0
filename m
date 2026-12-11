Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964308;
	b=zlPJvtfawjqoYTM8tUlsdErIIt0bP9RsMo/x9x/gfjqUsli4HGPnrmBm1MbmD+o+cVZ4
	 LDTHauoFqc1QbOrED8AZx+UuYkrzvRt42ho0SIQvZCUaxV1Be1McJ3uULhIt8R+CcTLoD
	 ZmXia45XAQ0evVWNeMcddnSSSeJTWvl/5H53g6ftt0snlv5aYPQ1Go2tzCdt3U0Be4vnY
	 I+1nHqpDDybF5qkeeIOY0NWXJpd1fE5RfW7E39xzZ76uPutXOzYKj4zucjYgz4ZfOFIFS
	 jUHZGH3QiwdeZLg+5Nipofy/psqK/j9ynzohXHu7yvpAJAnbi7OqUByM7EvV+9m7nYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
	b=A3DnKyEZHQ9Z/r8RHEMXuOiOSYldwOAo1crbzsAs4xgnznSQjnnaSca0g0/syNPjwEjt
	 iLlffKyv/q1l8Hb3XyX3gd3PB5LpCoYdqx6yYjCVE8FpdMzgU38yUB26/d/A0rAu3puhq
	 MRdmG+PsVYLnDIxs0ytGAeueqHAlK6gSrwznV22J/qeFXwxlXmFRr+JdkjwRVbDDFE6+z
	 cbq3rtyubyjZZ2AnO/rLUIqdfmFoLBu7zKaQe5kgOlrgi568M3btWONDkZYKGOgs7qCse
	 LeB8Q34VVLLpjyUqAPASBmYpZ19jIEBYr1ojblfWCAv3IGd39jE//qdNDQiDWa2M+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXqtMjBG;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27776606A330
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 04:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27776606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXqtMjBG
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso149993b3a.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 20:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964306; x=1797569106; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
        b=kXqtMjBGFQqxfzVmLel/SJsmPXRWCLwA8gPukHFUef9z7FI/VQ2falWFp+LOV9why8
         6lYU+AmdO9h9qfal8V9OIH1/Lu2gMHiRbxSF4MrT6IAYsERUx0IuWrnOK0eWqs5lrTWu
         0jnx2sBv3dFKi0kK8jHV5spdzC2C6wsAs6JA/R2Z+7/67KXR0BEt1QbIriKffNIdkNvs
         SEdQQG6jc9cX+5kpVX86Cxe3B16eK5adFW4Jn4Pw/e6DQU4VOujC7SrFGq84BnNxRVaY
         b8fOzJLRPSEpS1MUprDwbUCmV6a7vJi1o8W2gwZw/RM0HrW225EHoCqdKTCO6WNZjmI6
         p8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964306; x=1797569106;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZQ5rcvT+uoWmO63phQOQ0Kv7oV1m56MColu6xwhABo=;
        b=gIvqOtw1OjEtVPzPGES21M0LlcvkBIxVmHIWhJVGnTnzO43flj+nkja/RaVZqiB16F
         1NCZ64RRH7nQ0x8p+Q/QeVsO2u2901+61z72TZaM8VRhW0mAoTiWTzVNU8pEWnqiwBtU
         3maU6UK99BeLmIqH7AkszSLYnGM0/4+AADZVbS4yO1wGSOcvjEmzAhIMxuQhleFEUP7T
         UtEzEBjRXVYo1sxPpA9l+s0SF2WhSkvgq7UPh8NBc9u3+Yj0qrk3WygRvHUFNGEEcGTe
         RzAO1UrLpHWxdtF2BgR+Mqloz0SZGD/2d7+uLe06OxlC7usjvrkfsOWtKNGkXLGo/jZo
         GsSQ==
X-Forwarded-Encrypted: i=1; AL+hErFF0OFGt6Yw+HxlMq0svNZqhEP6ay7LNOwg+fuhJJm1AYPm1ib3jomrwVwRnNsNwn6f3fxMNX6gGp5KPnKR91U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGghjkBt39IfF+scitPCEr7EEbdTNHXobeb0ylloFfWBOixbSFo
	Xvcq2kNDxXV/aYBPb9Z3qfQbYhH8oB2T4CRCQYP78M0qByx8PUfGHq1g
X-Gm-Gg: AZFdTZcEefzl8Q5LD/b3IpspwJj3VEn5d+lV4xTX+YshGh/XUIvLgNq0kcFu+Dlb2xC
	20sSfX1pDc4kyDjo4UU0cPdmH+36lPUJNGK/3x5HgVFTEEMVM7kjcQafwYFjJnv75gYb3b05Jb+
	zNU9/Di/KQvxpJTCLrloiVwMTGu7cRLHzSJzTCxP3zOL4BWx/9gP6jb5cDOJXP2v74AQ1BrHOAb
	d238MzPEB1O4PBdvyLx9A/YEsQdV/eIObuVKIZHwpcm/AGvNgftaCQ9h5QktzLx/diSRCYzIUm8
	qbdCWiAU/16VMj6NyBmqVWGF/YoX3YVza8ampoo27Rm5bw4vc+L4JqhgMb8fIUif1NegzGbnhX6
	VY8MrilhfmnTP0oFspl3Soj44k9fnGU8MLQWcXeINR9qZRfLOgOVQF3xJiCjC2NBfF7V0iioC1K
	XyT36uZXjik7l26CJL5E3r4in2Up8NYRwRM3uTC5pX/2ErZ6ScYN9Fh5oONQ9ooRnhPH5XBB4Wj
	R9SnAlaHTlQIw32n9m/I2d7t000pzJRakvcArnHwgSpGBqIplm1sdymLPFPaPvjONyiB8IdVZf1
	ceC7Fz62rbGFnwoQ+N+wANlILLa+lOzpF6C0rzwKjSrRAUR12I10+QSLi4E3wAFN6hUL32KCSh9
	BkASyB+fDcUhT2eikBSizAMNlrlmiEsr2Jg==
X-Received: by 2002:a17:90a:d003:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8c2fc01a9mr273154a91.29.1796964306431;
        Thu, 10 Dec 2026 20:45:06 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm1322958a91.9.2026.12.10.20.45.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:45:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 04:45:05 +0000
Message-Id: <DNHMOLKD6ALB.M4B51Z9P0V3P@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
 <rdunlap@infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 1/2] libbpf: Fix integer matching in CO-RE
 relocations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Haowen Deng" <denghaowen59@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261210083724.1489-2-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com> <20261210083724.1489-2-denghaowen59@gmail.com>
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

On Thu, Dec 10, 2026 at 12:37 AM Haowen Deng <denghaowen59@gmail.com> wrote:
> Match integers before the general name check. Require equal sizes, then
> compare signedness unless either type is plain char. The kernel builds
> with -funsigned-char while BPF programs can encode plain char as signed,
> so allow two plain char types to match regardless of signedness. Keep
> signed char and unsigned char distinct from plain char.

I'm assuming Andrii will take another look and land.

overall lgtm
Acked-by: Alexei Starovoitov <ast@kernel.org>
