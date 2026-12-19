Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662895;
	b=bJPjnqt3YAqB+MhKQYzC8VFvWEtiARpfJ+y40sIiQWLAAic/G+zHTPrDWrQ1fpZ0KzWt
	 QcGBg8kRUehIixUnmSL59GRjEJtDuIwUJviTS1Q4LiscWKRKRngJEY+hd2ALINnXPp13l
	 /jUIDFdPCZkHiUP/RHdd5JtrrBnzaQjQ8rweVBC3zqv21LqnxbUvd9kBtb5fIquKPuI+5
	 aF3QGJfCYaknuVuEUCiYTyaB3AgxP2MMvjCURFnRJ2ETVMVF/a6+f8RxkF/h1ZPRYcfig
	 jI0Tt9LCmC908t3mQudhxDCoP2I5oahbVxq9dPCHs767LtpCAhqydT6uOZJ+/fcXGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=NCgqo+xysI/gSHGqJZ4oK7kWwud9ZLcHI/JVC8VuO6M=;
	b=Ym0r70MslCXcu0GfxiJF6sICZj1aQVOaoGr7YiRkCnoj8RCm6LZENURKUwFUsZmsJzvF
	 JW93xW2sZQI8FAm1pVvs/kgROBm+G6OvmksHQfwpoo6aOqO7wGwg622ctuawh6+esSN52
	 eHZJ5mAcQkITTXYVjleqDAJcvYmBVEB7O9uwWa8uOw2WyZ8YziiBnZ3U9zSr+Oer0AiYN
	 JAvIEYhnfdXXw8mHN8izsf4WZiJxAyA+jAczoKdK0wI58Ou/9AXR/cDNCVBwxZSfxrmlE
	 Ijfat6BwXW7pj1+3lz8UgjAS/QIZ6PKloJYifbia9ZVhPqK+Q3n5nZuLJrbJ0ywru5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOLbI8Ug;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00437606A32F
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 06:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00437606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOLbI8Ug
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7dd88740877so498210137.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 22:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662894; x=1798267694; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NCgqo+xysI/gSHGqJZ4oK7kWwud9ZLcHI/JVC8VuO6M=;
        b=xOLbI8UgQe47eBuBJpdYzEPeIo5wRSuzisGNYmEJJK++R/kEqVMCUCvXR4/57G3nUi
         wjxa1mPSzb2wuESkOkdiG885+sIOqqLKbpudEfXDPHN608GgjPnVeJKoqt0xCIIaFHbb
         ERPWbbIEn415emRVhz8T0klYnHNIdnqcfWmb7+0oeRNnp+hthVFl4ny1ZPDJhNyO5lgG
         VmMmzEkC7wHDdB5onafFS2PHIe1NXM1jqpf5abPVXZ0SGTX0DkNsv8kp9zLs83CXx9v+
         LAg7zb9gk6OHhkrM+4koL5pLHh/rLK3GU8nQygfnFIBLt8yY6sDVB+T915qv/T8BbAFB
         jFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662894; x=1798267694;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NCgqo+xysI/gSHGqJZ4oK7kWwud9ZLcHI/JVC8VuO6M=;
        b=qm1cEtd4gzG/s1zidIW8oewlRAV/4WD9kyWFTdvET/N0qxjQc1CuMlrYJK+olLaqMb
         dWfz3FAPiUhKscOhMbBlSstXuc89tBWkdmOalJbsP/VE+FiR9z3dAA/0zbkY3bXyzWEB
         hSn1CnMeqGvx3A8BRDzGT/82m2nuJ+72Jh0xtAH87uec91jpowYLjnJvUiH+nXL8dwwY
         ymnV49jnlJ7wQOEqheVSf1fEmbZrpoDRejbBwWk4AttDud9a0BWbshLYsn4YfCbWHtC2
         UYXdAGKe4kZJiSxZxPWLfi/fweMNAxJqdGLFQL6PtTL7SIYD0h+dYokPMR+rT9tBFBZK
         nInA==
X-Forwarded-Encrypted: i=1; AL+hErGbKH8bpB7I3eHupD4KJr/eVfqb/k19BYmsxnwhCjGJmTvqi/f6YQOwTIjSgan1NaXNAwoIj62D2CyuFDpBrRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP1eGU7ajmPtYMUc3rVCDBtOZ3n27UTkk5mm8im6Hpt2ikyejQ
	T7tujLUsB0mUa+ymlytqQXsabYR65nSejF6sr52w1HfQCIEAKEYP8DZ3
X-Gm-Gg: AZFdTZe9g48ZdPuvqKBldmzaOPGzrXhmLBCO4zNeSyJmNzVEzzXEccvAlsNwcbCDZ8m
	vicQHY0M9xUvqNlnGCOTT39OLcWosbaORPFavxn+JHGhWe4zT7c3XI9Yz2mnMsa6+1ZqG4MWGxg
	4FbcsqdynVeEKic7XxefMwyfrcM8DUF+oZ/Hk40qF3KgjleSX4lpMSCVJK3++uCs6aDCE5ctl0T
	tPq1ftrohSFxbUvrX3ZBZQj8gYupLMl0XLQZhaZD13ZDiuLNfKs6VwNuGGV1EWNyA63ni5bWMj6
	G6D6zbLqZnfsFsqCUHW5HB3rT6Xe/MX9N9HksHt5XPTAnulaKwjGFr+KoslqxLfGcg4QxdeS65p
	gBBPAQt0dLRNoA7jAMMtVvFoCmDm1OoJJ9P7WqZ7fw/q2BMSgHqHRe5rqEDbaKG6xmeC39XCOOZ
	5PBv+8NNKgB4XoXKwNP2OCdv4x/D4OHGzSbJ98yEkaBSzcofb57C0VDxIaYsK421SRjev98HVD/
	Q/5+iPVlXETQjqQ+dMOg9JoIUSOFnfHnxKzh2QKUN1ypanwlSnUlES49JXlV6Y1WGPQ+UGxuiZx
	ulCHh0Ci0AY0lOFx+UfWR0w+5ZiLh2jX0UNAP5GqYUSn3ShxhPBwlUgAfFutxZ9ZYZubEvXtpQg
	SBqzsKVXlMcrqblCInzkZtlXGbBHwLve7bpSfXWn61AR+aaPKtnX2VYE=
X-Received: by 2002:a05:6102:54a1:b0:7db:1584:498d with SMTP id ada2fe7eead31-7dd9093c499mr257467137.30.1797662893709;
        Fri, 18 Dec 2026 22:48:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9089d5ddsm291002137.6.2026.12.18.22.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:48:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:48:08 -0800
Message-Id: <DNOIB6AHFYLE.3GZQ7AKASKGHJ@gmail.com>
Cc: <andrii@kernel.org>, <eddyz87@gmail.com>, <ihor.solodrai@linux.dev>,
 <daniel@iogearbox.net>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <shuah@kernel.org>, <broonie@kernel.org>,
 <linux-kselftest@vger.kernel.org>, <caomingpei@gmail.com>,
 <alan.maguire@oracle.com>, <paul.houssel@orange.com>, "Sashiko"
 <sashiko-bot@kernel.org>
Subject: Re: [PATCH bpf-next 1/2] libbpf: Count modifier steps in
 btf_dedup_identical_types() depth
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ahmad Wicaksono" <supersonix03@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261215050257.8235-2-supersonix03@gmail.com>
References: <20261215050257.8235-1-supersonix03@gmail.com> <20261215050257.8235-2-supersonix03@gmail.com>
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

On Tue, Dec 15, 2026 at 12:02 PM Ahmad Wicaksono <supersonix03@gmail.com> wrote:
> typedef P -> PTR -> P. Two copies of P, used by two copies of a struct
> that dedup compares before the copies of P are merged, are enough to
> reach this loop.

They are not. With two copies btf_dedup_is_equiv() stops at

  if (hypot_type_id == cand_id)
          return 1;

The selftest gets to the endless loop because it has a third copy, P3:

  1st struct s     2nd struct s     today
  ---------------  ---------------  ------
  { P1 a; P1 b; }  { P2 a; P2 b; }  merged
  { P1 a; P1 b; }  { P2 a; P3 b; }  hang

You made that BTF by hand.
The Go linker emits one P and one struct s per binary.
So wont-fix until pahole hangs on a real binary.

pw-bot: cr
