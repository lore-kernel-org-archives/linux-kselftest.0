Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862778;
	b=lDUMxWMYGPeUlvb4BI0LEbVHMSh03FPEGP4fiUfuAir8euLMSO+SL6Y/uwK/2SfmX8Po
	 Tbc7ho00a83PxcN+YLdXh/0twDPEz1L9ThJwB8l7Mq7XkBkJtjhdnOsQpAmnu6DqTl/Js
	 MzWm94J9fV5DGGM8zNxNLbEgCGdSRG4SlhPL9TzPUxpufaaB+G0papiYVsXsxpXoSfUEZ
	 DTmIDUb2+VtVIDQYxTjckCqcvjEux8p0s4TtJZUJHbc3komGEmOoocgPGmzKpYN/Cocm0
	 d47YcRw44EoAN8eHBl43NKdBv72420VVtpoztFybx5mY1uoip+1Ky/Kbt1la0p50m7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=5SdztgqsrBzYYTHbEOu/GX/4rogyuMkXDVfU9ypt7wSk18OR+aLfAsyFAF949pzbualZ
	 FDQXBZWhEHmVRen8nNsKrVtqgni1bfg422/ezXsh2j+L9I0P+YX5W7uG9E+EMaeJ8S47v
	 VU7g2ftqkR9w0K67pqY8vFuWQwGThtWZIbNmrKHwUurkfmivoNGAB9+sRQPGs6UaKAqqE
	 VWVFEOywtkjOie0O01EAwmouZxBUfTSUrjAD5LaeYxYiF5cH7e2wvLqsoYhCsJBVYUBpI
	 fT1fUawk6RzCvJU7PDS+X/YDAp5ALevvnT4nT+qCll99fCdgMz9F2k+mK/VT+FZIikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC87606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDC87606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b51871c5c4so3618117b3.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=sBZTaW51C/Fc2Qj2Er36jpHaYdS68epAN2XPvcp5eu9YR0oBreA5iaYMYedvnEZgUS
         Bt/m/j/+Mz/nfcSTJoSEbJr4xF7K/NYBb0Ru87JwITm4GiRz9A/4lDAmpVIlSXYuBCja
         YqRa1+cgeHeD0KXzRmf4Rju7Egtzc4HIP3MxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=IpoUFrIRssgMxYVXl3cFJf1O65CVeqK9lCNA5zN3INzsjh2dOLGR+YoCAQL2wehzVg
         HjSgb8aFb/ttS9ePC8d02k5Sl7TFvV7oI5ShH/gMF9NREq9GmKBk7xOuhbqLETJV0KBz
         lKoEHNkM7XonirXJ1S3N8vwD6jhsDBN/xftPEbqAnSttwuPnY9aGw0IVJIY++phulaHt
         x6KsffllqRUJfDbC8hL/YckigwhnxBZBluydMGawqZOuFrL5Rb6gV55cN0i07iAX8D/Z
         5O+FN+5DiSq8MNqUTVpGA/GR4WBiq5Q/1tX4rHJ9qdrY/zKkMDZil3RXULljAOkBbr3j
         q48A==
X-Forwarded-Encrypted: i=1; AL+hErGytJwiI15kv63LBxCTUeShMrE2tui056zvS7q7mDEsHW9JHs9KtdeRBmPDFj1ChoWfW0Bxh+Tyd/HUJGdiqto=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xO9ll1OaVCJ/LHSUrE5X2eNCJ1k90CG39u+s0/nZZ7jEVb7ML
	j0EbkcnWGRqk1d1FSafUUmMQ1syyvW733LajgWapGJgs/pnhm40l95fmeOyVUQAHFTA=
X-Gm-Gg: AZFdTZco7am0JjszXzahuXxc8mCJzMqD1OyGSv7l3fih03Eo+dYTQL2D1aEn1cZIx+9
	q8NpnPjUBinowz5e+MUPXmrQvhjagXOI+jg0oZkkcX/BISaSHBpcyt4kauMpr/GgKLci28EiDJF
	1uWw7AD0FpDjUTAXrvoQtpio9Gz6RwQVES/THn12WpsGrVw2INtjkquPp8Bx/qZhU7aQJqhX8Bz
	ZR2EKcZz55CGAArOvj7gsJpWYsFwGiQD19lb++EtndxbEpirVZtPT2co+84DTUi/ppEYt/w8NNg
	P0KYQRjLkToP19qjz2dxGVoCN1rQmibNH2gyRWXTTLfPR5Z5QEf/+BNf+UHdgiLokHoQagzG4bW
	Fv/bYVclgfSkUtLK3+jwOq0GoM4i75Fmg6FJIJOMng1CkYy0RUgju2+ebXuaDceAUaGd7IxS4Mr
	b29DepUqzvoYNvg4UmTcqy49R3UTIpZOSMznp2QAAzSROGBcdsXEPqGXqOQoL8qM9HDWb3sFnBk
	+0g9dUnIely2wadmPR/yOesMZTKSS15Hsjx1qqNMXcJocdJdmRUPruR2sqL0WuFReplT4/TsPK8
	SsQDl7IriMxnHeQqwz2VkA/H8+LXFgPnSgXY3AKD1RfF15jHtqUZe0boKBhlwBF8FKKdjBKbcN/
	Vi5cGBT5Ihlg/nXZuOcse3VnXVencKlX4aIZsGiMbQO0rphXYB56vIsgmdOvLMhXUqsSPQbUm7v
	5Oz11l8bu/yd4k8sMaosJ1a9+54trVqr15WABELCopL8DfaZtw+y1E5y0TJcX+wze+7XL3y8nPr
	yejusTis+GitG7j/ZY=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1

