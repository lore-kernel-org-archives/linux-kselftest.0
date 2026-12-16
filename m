Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414617;
	b=KCRvVYCLKJ0MB76M1g2XEz6PHK0xR+9Sc4qpXQeUZ7PRMVC7GeXlZPxGcJjoH926GFDP
	 094HhJCUmu33S9mUY7NTeKPyoNB/y2pdEJqbcW9aO7fV7Ign2TPHZqvIAW0eIB5mq2TAc
	 gF1i76++gQRCPmdxLBILww1yeup99dlbFX9BRhqj6BqoOENNCkuQLy9R3PIWO7SEHkYIH
	 bKZhNn/OhUqsNr19qhBY2tS/3w0e9N9lTH3P8yQzu42sFQZqPIKsa3CmAhEOASBe+387q
	 fIKc7bGuySH1aCX6dRu2wJVGSB/7lC4KGOBiEvV7+XESSK93LxYvhGD36V04Fi9yh3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:In-Reply-To:References:From:User-Agent:X-Original-From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
	b=KQQuZPuX8j/0Nvl94SdeMviTwSXttRpbiE+6QDQ7jr/3ZYKeAiJHiKTzCbnPGF8s6IXz
	 lDm9rDN31K4NzyPOXcr/TV0F+TVFL5+y7YpI/51EAffHxJ3e2pCxZbjARVVWL2Cx+pV63
	 PpUVKA2GQz2NKHFJmsi7cIIeIctnwcJ4JeRU1jo2sj5E31Sj3/VCzq+GPEI9wli0MGKUF
	 xyd+6Y18spxZd+meLUfeWnvSAuv89y0JD2Jc/lwTaBvxrqCRaHBFPLpz75N2q1zg5mmm9
	 wk70wbddhUSRPY23z37clldRtYokLtRbZ0aR5l2E89sD5lZokIdLNFTuXvZlSZPjhgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eZKa3pwn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27603606A322
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 09:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27603606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eZKa3pwn
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b6fc6923f7so17142387b3.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 01:50:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414611; cv=none;
        d=google.com; s=arc-20260327;
        b=V2EXlg59lfWMVDwzM5PA366QbTu61TDzTBYKw0d8/uflvbyDwoXZ3yd436pRouAaGn
         D9q7H6gj+AF1Elh7n7fGSy1iYenK4Mtyp66kEYGpYRO4is/YrB3Hx8+KOtqEiku2W6b7
         4JrVgARWfy1zD2K4JQHBIWSeb60I8j2a/6UEhfldp65s2O8TnhIpiIjwotpxfZr7d9Rw
         C2lfTFQEJT27gqaLAgNIfeAaC//ljEfztSa4spEQ2PYCpU7bnIb08HmXZhkW26WlMc+2
         JfMfEMw2ZYMXKf1z2HgcC6uxuMs78L3tzKgddJJttMFSzWhMPA9W/owkQg7989ewzpoQ
         absQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :from:references:in-reply-to:mime-version:dkim-signature;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        fh=7x4tVXWNM+UpxOHMf/jHfvf6a/OJJAYcATfWtNIzuJQ=;
        b=ctKQefH3FEInXkrn735AUH5iMD7WvtoVxdCgq8y5tGS26/dSUjbXgx1hQC7+OBoH/3
         QV4CD6xPv89ZrnfkU70t0WinUNKGPhLvg9QZ1wucK5NRez5YzDwc/6Z4HxczZsqqpz9U
         qo+UAZ1z9J4f89secsy1ZhmN46LF1Hw1FFIBQOGXefDiwinbNdas+WV1oceQ0FrF+mhW
         xZhz/ocaGT8a+jYnyk0t2puKb45i+MZD+2YG/T3XKkDM5Nz5JCgaS8bcKiFsHsxd+/T3
         AToj+akqhCVYkSsyre+ZLlp4+4zgaeJxSu9rfcGtCsDTwBkhKxj9sIVrKnAesjUAxgx2
         bRjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797414611; x=1798019411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=eZKa3pwncl3e0AARSw7sl17L6oR7ijQuWU9Y0kZW6bDn5NbpPRHyLW67o5fpAlUpEr
         E5SeGrEP5o7XBlv1YEWzB5968YBiuttGm2lF0loxnKiLKjK0BLNAm3pymvZDffmjnDvS
         cFqVUOB3VkJ6DleALlV3rXkKvg6ykQ3BLaIvrC0apPFGQGTEbXjbnT8rQw4fGFtMRA5a
         zj/2zox5X14YWEAdJz5QHhvrfwenV1pk7LokDzTPOM182aDfPGufmoL7GBMCooi5cVg8
         AG6h0BPxrTvFYGDl7esb3snKr0oqIL2Fq9rBpmingt8HAykmzP5Am6mhKIRLj0roul6a
         zNfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414611; x=1798019411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=l2BjZwPMo+qPktmexoEdky0wTNVjHhpo5l3oLwonT/Gbh6gILXGfNJw0R1g6kWYxYQ
         uIi9mr+vB3FeS3gXD2PDJt9wM4oZTXCSb3aFLKKHzPWJWjaMtxVVeu2XapH3OwE5H1Nl
         VBruwwI+2hp6DCfyNU4F19e3IWDbxda1ciocGQh9+07b+/j6ehTHrrlEXwm7M3C+2SMI
         bh/I4m+B8HScqPI6cOXAseJZUsuL2Yz2n5X126ijqVik+gA3wz9y1eMKiF+mQkiW1ICX
         q7GP5bJkBRqCil7cDqVLP/ClSrYMnP92EkAjxuE0Lj8CedxMfMprHIYKP+IYexYftjQt
         a/JA==
X-Forwarded-Encrypted: i=1; AL+hErFKSu5hpkS+uv1UnClgoN39coYbxMLuPjCXQG3xpK8Kph6L+PjUGsoqJo63c3uEouUCnp2wTGcY47jl9FVB0lo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAQGmuM9zqLQJVLhFEG040KOgPzKGSA+dDJiShldKdek4MpGyf
	qhAagtbl+mA5OPiYMLRet366NLWQMovP+XiIX0JvWxpCxW3VkqaYKuE5XH0AMdFgYsYcGNmP7Pi
	qv3DaAI9Nq7fqWwewtbtxmSvRblbIWeUGnR6ta6bS6A==
X-Gm-Gg: AZFdTZdGNDRd3RgnbKo8hFUrPeNenrJg92R4/xrrDv5FXlIonuqDE7iOsSOacg84umt
	BrmmYleMz7FEEWBatxZwkB4Zxst9bAxVHnb/D3WScUF/KwBgCGu8v1BCdTzL32MSZIOgWPXlXSq
	3NgEvtKF4MCLEbOfpmXPrgPOgHuWt5zRrHUiTAGk8c6UMO4jzThko84gptP+C9NaDDt8aeyxkLZ
	csVI25+9o2K194bCSsHS9tjhL3xJ8ha7dupErJBm21WA7TaZ+k6gM7Onb/JFUJILjKHAqVuOYAW
	yGVPu7xlxO8O7CQLgKHFiuXR0frf5wyJvFbuDi0OVELuwo7SeT1h4jdHnJ9tjciZgSyOBr39bIy
	fNKy60zDFRYXdAks3O7yaj5KuRGy2GGAbqUjpCK66XuvMja8D0BaBGtWtWaGe
X-Received: by 2002:a05:690c:a213:10b0:8b4:ccfc:e38b with SMTP id
 00721157ae682-8b7bb0fc5b1mr5770027b3.24.1797414610871; Wed, 16 Dec 2026
 01:50:10 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 01:50:08 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com> <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Date: Wed, 16 Dec 2026 01:50:08 -0800
X-Gm-Features: Aa3M54o_dyr64SMpUSK84_YJdOqQJZ4_4mlvZnputBR6KtGNhYmXyWUtC8w64Gc
Message-ID: <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
To: Clement Leger <clement.leger@linux.dev>, pjw@kernel.org, 
	himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	alex@ghiti.fr, irogers@google.com, adrian.hunter@intel.com, 
	palmer@dabbelt.com, james.clark@linaro.org, will@kernel.org, tglx@kernel.org, 
	corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, conor@kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, anup.patel@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On 12/16/26 4:51 PM, Clement Leger wrote:
>
>
>[...]
>
> Hey Zhanpeng,
>
> While developnig tghe KVM SSE support, I encountered some crash when VS-
> mode is interrupted and an SSE event is delivered. The problem comes
> from the fact that hstatus.SPV is set by the SBI when interrupting Virt
> mode. By doing so, if the SSE assembly handler doesn't clear SPV, if a
> trap happens while in the=C2=A0 handler (page fault or whatever), upon tr=
ap
> returning (sret), the execution will resume in virt mode and it will cras=
h.
>
> The fix is to clear SPV when entering the handler:
>
>  =C2=A0 li s5, 0
>  =C2=A0 li t0, HSTATUS_SPV
>  =C2=A0 ALTERNATIVE("nop", "csrrc s5, hstatus, t0", 0, RISCV_ISA_EXT_H, 1=
)
>
> Also, try to do that as early as possible (ie right after saving the
> registers so that any trap happening early in this section behaves
> correctly.
>
Thanks for catching this!

Since the PMU counter delegation series has landed in
riscv/for-next, I'll rebase the SSE series and post v15 before next
weekend. I'll include your suggested change to clear SPV early on entry.

While reviewing the entry path, I also noticed that we don't
preserve `htval` and `htinst` across SSE handling.

If an SSE interrupts the KVM guest exit path before KVM has saved
these CSRs, a nested trap into HS-mode could overwrite the original
trap information.

I'm inclined to preserve both CSRs as well, along these lines:

     /* Entry */
     ALTERNATIVE("nop", "csrr s1, htval", 0, RISCV_ISA_EXT_H, 1)
     ALTERNATIVE("nop", "csrr s2, htinst", 0, RISCV_ISA_EXT_H, 1)

     /* Exit */
     ALTERNATIVE("nop", "csrw htval, s1", 0, RISCV_ISA_EXT_H, 1)
     ALTERNATIVE("nop", "csrw htinst, s2", 0, RISCV_ISA_EXT_H, 1)

I've run some basic tests with both changes, and it looks good.

Thanks,
Zhanpeng

> Thanks,
>
> Cl=C3=A9ment
>
>
>> [...]
