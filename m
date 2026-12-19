Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662782;
	b=oSzujmaWu06oQxzHHqppguhg2oD1HL1WZweLY2rQq8kQZeaHSPLClOimnzLpjirDOf3M
	 1hg9KHgxis5RGXnchwkPpfeKEs3fhQ5odf3dP8PTtVjO5oUrGTKkPES29Lf4TcldlkrMG
	 DJd2T0WqaLNecw7dnii7F1M/kWKaMrPuQ6F35CQtLrqvK8P/wuEGs0INm+ih6YbcCbRlt
	 YcZUmT4yap9XmS2ImyYLUiiZ+iwwDxmBNFZeFqMePFTHZKy/Ta6Jqlos0xA+F08VAkJQp
	 WmmB0ZcWNF3Cq76ZIqAXDft5SDwFcVB/G03Wz7Cie4647fE5U2CIR/8TH/WCo+qotPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=wr6T3HhyGNCiFZCmeQZbASws2ZL856haJuuEAp3b/Us=;
	b=RvabZ9WNnN6KwjRXfI/oaR1rNsTxS3LoutNLaw7k8+hgYtwnH2TaOsiwM/xnX6Ic3cUE
	 8XOP3JxLZ0c4WbysXR/Eob4uLXaV5pZ/PRoucnXbHjwyKNoKuLDWNvzzfsuo+ipUPd5QN
	 OAwuWUZ7PIb3LzT54MHbzsX9tgN8TKSYN2sIEd9vfwTyRZYqlFk0AcH6T5sPi/3GMIN+I
	 928bAfYQVC0GyFDFRgJtzp0ehtrSFzZy4w4Nz32iNUi0wLkHPAwLbs7OLfw5PfbuppSZf
	 VPHFLhVkkaWpIKcWKr6DwYHaNuq3Z4TCJxu0it3/IKKNYln+yl6CCVG5A+CPV454zFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ES3WUKkF;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF37606A32D
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 06:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF37606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ES3WUKkF
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so1502023241.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 22:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662780; x=1798267580; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wr6T3HhyGNCiFZCmeQZbASws2ZL856haJuuEAp3b/Us=;
        b=ES3WUKkFjCnfQYtcCsdvgwQQaMNbQg2MOTgi7vPKUbrErFQ/hmiOf0wZ7lFrPQIKmB
         M7NZksy1IJIzt4IT1yDEH84+R9Glnnsmbw9x/xpwjP19CGe5RqmNsJv6nZnclUo6hOX1
         ndB/LCV74tUQ2v5f5S92OZGT8nPEUwrE6iTrctlO7+ZBUzVRxzs+KuRb+UX00yFaUMvY
         LtnxZpOiLF8Bwg1dehMfP9DMPXQlm0xcW6m8yu3ZUUytb1LNp3pd7/28SeZvIjRZNVLv
         qBs7U+9E9/hIHQ5eSh4zsAYqcz4jI5se0dqYY2hk3SeITK9XrPPbOz+FAd5loetXlLIQ
         6vPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662780; x=1798267580;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr6T3HhyGNCiFZCmeQZbASws2ZL856haJuuEAp3b/Us=;
        b=y7J9A7Xh21kxKzzLa29eF4Ya4NdP+k0Z7HeKlwj2e+Dn/iUCTR+owVnqZ9x0c7KwUF
         kKb1MqNOFNxwEZvrlkyd4njEKal1RLsrbr+J3YUUWtwjgyTA4bvsH70ZNhhVhL3RVm16
         FkHEEqzs2tu7cHCzOcsKU5T6Iypk0kN2pUXK1FFFGdaSJBaKv7dLRep8sx+pLXJQyF3Y
         HbE/klHYqIE7IsBFNAD1CihhI5JKpYW5FMoMReANLrLfiVl6w6I1Uv0DUz08tXZjAhHn
         PJhrf4pI4PhGsdZtc0gB6Q6X0vom6iJbeUzfkQLuZ2P6MXJQQhVwX/cvjONjU798W/k3
         ixqA==
X-Forwarded-Encrypted: i=1; AL+hErHdK00XSUKzjXW2O4HZgDzHpC/mSc8ebh1ow8W6Cjtp5XB641r3liZjt+d1IiMtwLdwaJG4pGvxsEWe4Rl2CeI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlJsI/XaI3P9sNoYSc9U4NDL8bnJPL++yg+lUkshg3O5GM5kkt
	Z+buqz74DidZYyKuJDCl2SvBmfTJFmb3LiwfNti4VmGwfIOXC1m6AHw0
X-Gm-Gg: AZFdTZdkmSz2MfA5iDAjopYTM8i2ACPueQ/XoP2pssui+MfmGS+ydayqT3xY0FYsiuv
	xjrU3bdfuMEQ+1aNW/dbShUFHtEDroUzncMSwgDqvBzq7ZSnn5cqo4nEU+yXMQgjJAQa181H/mW
	6m8XNGGfdojEgCepmB43+pmHqTb4wJNHVXlYywfXAb4hlEiWP9v57RSG01RmfMuAXBj/GWmA8v1
	b1iowmNTSPW1sXQW2Zqw4UWHypRDL/iDkMvrYtM8YwgglFJieBMn2O+fyayPncwD8EmBKe/zw0A
	Rtl7BWTKIQ5272RO+rpa+Os2TG6Sa5zB9rC9CeCvqdV6iebG2uNviMYv71us6RR0hynn8waKfOD
	npFVLUQWRAgTgu9BOejl4ltPcmk9F9GVADRs6X0B9Itn07jy+Wc78zqLaKz1ejZ17hUlOfSf1fP
	Q9HLTTpaYu8zLQChDEw3jVegiK8IrwmOGfCijHpe0kvt+7s7njMxdm/tkMnq8E0I9c6ZmHmvQm3
	xOVOqIBiV3ISw9xXrhYQ8fr6m3SVVT0OVCi+2Kvm/A58Bkvr1Z15YdhVg+ymgv1AzsCMX3Kq4Jg
	qZszpEQJXkofoIpFJg+5hR+pNi0VeQN6iLg3GWwENITOiwqcHmAdCj5OIk4/BtLg+qWU3mZ74jd
	PbnPCvhw6D09WtNL7sJ7D4t/pRuRp5xavsA4o2AcrlZvXPbcRTlXcWp8=
X-Received: by 2002:a05:6102:b15:b0:7cb:bda3:27ab with SMTP id ada2fe7eead31-7dd9088bb6fmr260768137.13.1797662780497;
        Fri, 18 Dec 2026 22:46:20 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a35922cf99sm227657241.3.2026.12.18.22.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:46:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:46:16 -0800
Message-Id: <DNOI9QK4NOK4.1LZNQ16ROF6OO@gmail.com>
Cc: "Alan Maguire" <alan.maguire@oracle.com>, <bpf@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf 2/3] libbpf: Reject split base BTF in
 btf__relocate()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <John.Earle@Blackchamber.io>, "John Earle via B4 Relay"
 <devnull+John.Earle.Blackchamber.io@kernel.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Shuah Khan" <shuah@kernel.org>
In-Reply-To: <20261215-btf-relocate-split-base-v1-2-5d742a416c02@Blackchamber.io>
References: <20261215-btf-relocate-split-base-v1-0-5d742a416c02@Blackchamber.io> <20261215-btf-relocate-split-base-v1-2-5d742a416c02@Blackchamber.io>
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

On Tue, Dec 15, 2026 at 04:34 PM John Earle via B4 Relay <devnull+John.Earle.Blackchamber.io@kernel.org> wrote:
> against split base BTF has therefore never worked, so reject it with
> -EINVAL and a warning.

-EINVAL is enough. kbuild distills module BTF only against vmlinux.

> +	/* Base name offsets index base_name_cnt[], which is sized by base BTF's

No text after /* in a multi-line comment. Same in patch 3.
Drop this comment. pr_warn() says enough.

> +	if (btf__base_btf(base_btf)) {

This checks only the new base. The old base has the same bug.
With the BTFs from the 2nd test in patch 3:

  btf7 = btf__new_empty_split(btf6)
  btf__relocate(btf7, btf1)
    r.str_map = calloc(2, sizeof(__u32))    <- btf6 has only "m"
    btf_relocate_map_distilled_base()
      r->str_map[5] = base_t->name_off      <- "s1" of btf5, overflow

Reject both.

No need for 74 lines of selftest for two argument checks. Drop patch 3.

The repro is contrived. br_netfilter doesn't need bridge as a base.
Pls fold patches 1 and 2 and resend as [PATCH bpf-next v2].

diff --git a/tools/lib/bpf/btf_relocate.c b/tools/lib/bpf/btf_relocate.c
index e55dd75..5ccff92 100644
--- a/tools/lib/bpf/btf_relocate.c
+++ b/tools/lib/bpf/btf_relocate.c
@@ -452,8 +452,12 @@ int btf_relocate(struct btf *btf, const struct btf *base_btf, __u32 **id_map,
 	__u32 id, i;
 
 	r.dist_base_btf = btf__base_btf(btf);
-	if (!base_btf || r.dist_base_btf == base_btf)
+	if (!base_btf || !r.dist_base_btf || r.dist_base_btf == base_btf)
 		return -EINVAL;
+	if (btf__base_btf(base_btf) || btf__base_btf(r.dist_base_btf)) {
+		pr_warn("base BTF for relocation must not be split BTF\n");
+		return -EINVAL;
+	}
 
 	r.nr_dist_base_types = btf__type_cnt(r.dist_base_btf);
 	r.nr_base_types = btf__type_cnt(base_btf);

pw-bot: cr
