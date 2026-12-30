Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652148;
	b=y0d8KoEG2gzUxyMkrudTdw/1PRi/J2qtWtHFGXC2dk8/wrdbAxXz2ijyvf+aAePSrMM/
	 1b94+C3hOXMNeIbvGp8/sABvVA7Es/dC7RVrQ5gU02e5EHy7RZSLX7CasF2PtvI8T9/Tq
	 nANdsJv2NNylE6dcR5Fg/8xmKBoSBMCIHrnxRiMijKFcdjHfqWIB7asDxsaeuSt2ik61J
	 ehL3VeRN3KCXK4CfDcZwwcrBWAT6tWJPMEkgZ99F00KyTVp3ix0G4ht+yskN9WT5mkoQ0
	 Qlep5Hz3ymtaAg6IVckf5wdZr0IMFSmsemOwEdT1xSpvcUDrV0Vp88LeZfGPs3FBxqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
	b=wBiUGsQJKSYguntpXyNDNYfhKSL+tKN74GOs/jrZGmjLDCpPKSTcwoyixgfr2KmFe0c+
	 K/9sfRpvnH+co90qQ6wUvNvaA9iCnTQzcWb6/M+S2evnQMFHOh1PKq1YfgaCr9YxEV3P2
	 7OWg2I7k7QtLJIfibe7T/Hw+ssGSxOr1bghogadKnMOF5tspnXw8GV8K0yJGbAEN26/eu
	 wzXmycRKKGLIUfkTx3RrHb1CJqYhuh5GFN9XZxa7iLpJI50aDTtDQdgxM0plJknCaldrz
	 34uBwep15EQohL8tgk6RMHpJIyvXKod/DcN3DkcHGXM46VXZZsPEz86LbQcwChNXQLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ci5r7hbh;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BAC606A683
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 17:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BAC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ci5r7hbh
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5608cd83b20so124750001cf.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798652146; x=1799256946; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
        b=Ci5r7hbhOacZFipkSH29VFNhr2PxsXv9FqSGj81herwIjnzZVyco/6gW2lt8T3vdft
         +pwbrUATJ52OWhfQlnqqR84IDyfkSUT2L7+celS7oWRDmgBMTCQKGMzoE/StF/YmHpkB
         k2WVlpwoqOmBME33LT/dxi1EMk2YTLlYIHFnb4KZtsBRd/nWd718GtvE3H/eudNCbzHj
         1Z+zJFnpsPki+GCURb0QyfE7+4TKlxZPQ8IwPmB1EPUaSXgXWgZqqN76pKM3awh/I8cm
         BW0U/4Wj0eYv9yDioK5Ly3micu0OEQ5teKiqTm7xVNfleJnNP1YjiJvfumv6APjGhUAl
         hgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652146; x=1799256946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
        b=QxT+VTw28djqy5Mz0bZ4pu2g0qeGmfXU+v6qXW11qi+QloUYA9kZiqvZmOnrj9DovA
         ce4L7z7Gyp7PUZjQXKIUo5g2fS3bWCXctRKvy55HssFjlVrXLjob283WX33+bx1SwUK4
         8cCAU5s1pSFSAzW3JkEmwv1sN+18rp7Tu4v1mSPE2PwRZIm1/+p8FhTmC/q43AFk0vp9
         IChxo5ZO1cJpJ8BYDD/1JFWiOGhyFaqHUpfjMwWnqo0ttn4cjwdGjoK1L95YuqKqb/U+
         1bPCaRSTlwB3xAJnp9n1ZZfv/gE3KGZkSuuH2GQm4YH6AKDzLGEABObHFuCRvQn9LrH5
         DefQ==
X-Forwarded-Encrypted: i=1; AL+hErGbtn1qR0g/PI0FB1ibItvfoYqHO3iDuHlE3SllZvbecIWXsh4tF9z3FIXb28ZHPzSecNEw/eR58G3D0O3qJs8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6YYVVDaHUAOmO33Md4gKMCymoYZaVQj8JiqWhGBAOv/XPf6N9
	xKEJqMLnsarfhvvZlwxDL5VCjeKxKRr+w431EXyy3ow8dpfMrLL1dDihOMJ+KcfzXOwubwqw4PM
	eaxM2cKa+6w==
X-Received: from qtcoz4-n1.prod.google.com ([2002:a05:622a:e3c4:10b0:560:7838:9dff])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1649:b0:560:70d0:99a0
 with SMTP id d75a77b69052e-5608f4d7a0bmr459106671cf.36.1798652146013; Wed, 30
 Dec 2026 09:35:46 -0800 (PST)
Date: Wed, 30 Dec 2026 12:35:45 -0500
In-Reply-To: <20261222143944.586571-1-a879650736@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222143944.586571-1-a879650736@gmail.com>
Message-ID: <willemb.1237da85d9cf9@google.com>
Subject: Re: [PATCH net v4] udp: gso: preserve outer pseudo-header checksum
 for non-partial GSO segments
From: Willem de Bruijn <willemb@google.com>
To: SiyunaSun <a879650736@gmail.com>, netdev@vger.kernel.org
Cc: alexanderduyck@fb.com, bpf@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Siyuan Sun <a879650736@gmail.com>, edumazet@kernel.org, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org, steffen.klassert@secunet.com, 
	alice.kernel@fastmail.im
Content-Type: text/plain; charset="utf-8"

SiyunaSun wrote:
> From: Siyuan Sun <a879650736@gmail.com>
> 
> When forwarding TCP traffic over Geneve through a bond, a second round
> of software segmentation can produce packets with incorrect outer UDP
> checksums. The receiver drops these packets.
> 
> skb_segment() can return a UDP tunnel child that remains GSO without
> SKB_GSO_PARTIAL. If the inner checksum is CHECKSUM_PARTIAL,
> __skb_udp_tunnel_segment() calls gso_make_checksum() and overwrites
> uh->check. Non-partial GSO segments need the pseudo-header sum in this
> field for a later software segmentation pass or hardware UDP tunnel GSO.
> 
> Keep the pseudo-header sum on such segments. Continue calculating the
> checksum for non-GSO and partial GSO segments.
> 
> Add a veth/bond/Geneve forwarding selftest that exercises the two-pass
> software segmentation path for IPv4 and IPv6. Disable TX checksum
> offload on the bond slave so that the receiver checks the outer UDP
> checksum in both cases.
> 
> Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
> Cc: stable@vger.kernel.org
> Cc: steffen.klassert@secunet.com
> Cc: alice.kernel@fastmail.im
> Assisted-by: OpenAI Codex <noreply@openai.com>
> Signed-off-by: Siyuan Sun <a879650736@gmail.com>
> 

The fix LGTM, but please resubmit as a series with the selftest in a
separate patch. That should not be backported to stable. (see also
maintainer-netdev.rst).

pw-bot: cr
