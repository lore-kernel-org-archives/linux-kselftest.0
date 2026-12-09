Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830910;
	b=O4Wm13neGVQPQfzuGVMX9d5RtLZ9dPHUbCzYnOyA2f/TJXpD9rjkQP7YGyXcIm2HdMUG
	 c4hLLJroWyc2uIy3LP8CkQLJkOPgZzLFyt0dBSAqE7vJlsQ3pTAv+yIS4zLz4okMqdY/D
	 vZFHyZ9k8z+5eRsl9MP50QBCJ7ev/YvhhL3DrJ9KxhFbVsQqYlDjwHlRIbcJDqqOFASSs
	 p/zi/jlKKpFcJIwC7OT72FJiRXIQ+oFD/mdQV2U2/R7692yyCv93ksLl6W4WEQOMj+v8V
	 m6VeNM9nkygrxoGv57NnTzEFPHYatQQG8yXIsHbP30rjwqur2OqKTP/dFdI+WazqyHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
	b=RTQxScRnBfycORQRQXhxpJ6/075bWooW9eQfdN903LtUXtQSEjPtumjhRGBI1tO2rsXB
	 tDRm4vEaP6SXn67FozbPp05d2rTZKDbwE5kNxCkpZ0rUgJ7mdwsGPP6I9o4N7O5lmnby9
	 XewEG5NoeUbigv2eh11NlBWs4fPxKePaIZMtopbkozzOcswYn4xU9RJIRYUeLmlt42kEj
	 r14/cKSgfOv5xn9q0nzq8WK2AGB+TuF6Qwyngx+YAdsT8BCuxlG5+aaq3W8S1P9Xr/x21
	 pecMF10OGxlyR98oCRPKFlsGWgq7zruqaXiZ7hevkAxTSK6I90w0VEbwUK1NbuECsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HhkQ/rhX";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332C7606A32F
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 15:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhkQ/rhX
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso730612b3a.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 07:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830909; x=1797435709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
        b=HhkQ/rhXdKe08okmFTYDX+c3MbNwbRflgkSkryQGsC8zNEZimjsKO/MS4IFVq1A5CN
         qecG4do+luPLxGawJnFHpvG2r59btUWI6QEdtFNapuHWbqEoazgrqhFA0ZpNcBslzEuF
         uAZVGv/9eLIN2u7X8oCnrdCVk4nxhN8TEIKEWDQU3iE9ldq7jP7tr7Yb+sh4VkH1r3i9
         wFV63vm+8neJLjBR76wl/MZCvzddZo7YGfQ0MI0D+4OSk8U9+Nbk1eUR3jMeFUKG5pR9
         EBvOnq7R5X2jX8WS/DoefVqH8JM75f77JhA7j55hgcYefG1wFarMN8npLzz91jmzBakI
         gQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830909; x=1797435709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqqdShMg74yFaGKVSI7dYtlkpXhoNUJwtwGmbtzsnmU=;
        b=szPPErDytadf/gwcJ5b/+7bSYNceBGEzvqIwHKrX51OWp4xWxwzH64bh4ghxRu+WNM
         Os1js5NBhp2/sTQbGqiV4OIeoPhVfgj/7Bn6FHrjZvU2rocQ74w2j5rWNX/1W1W5+hA2
         uRHSbw9ubE4pGwGAG8Ec8BjKF7rJDyePBSTJiTMorocGQ1AtT22ghezQ9sXRpDA/X04h
         TbU2JL5OtpuaINZGUzE/X+1u4t8Fxo3uUowl3cVjmWqTP7mjfXstcQ53+gSJiqV1aCs4
         yuc922gin+PHP4NTFbFY3OjowmtK07uTdut0rxncg6ZDYr4x3WeVrFUxShW/MMlp+vdn
         2qSw==
X-Forwarded-Encrypted: i=1; AL+hErFIUgXZSnMFSJC+T9YV8E/VW9PLhOb+7URj6luO91CBr0EGMEoUamprZ/fBIE1VKlveaXEsZb0fjrV5lZ89E0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGonG6p5fyxhaGkZnLgXI8EGWYNvcSc+EAs1uMk38Dxrk6rMP4X
	kTG5BDQIiTsUho9M1EBKxsKkGnSujNYFT6mmRkGzwWcYLluY3CY7MeDG
X-Gm-Gg: AZFdTZdXonQwV4ilLoqM42LxRHjC2tMek++/f7HsWQrpfrDvzlGjwGuHwIn602RMApn
	ld7e5GnLvUJnLnppy5oPQNq6xUvX4WdgHWf43mWrsKy9yiN5AB+KaNoRGUpLL6zqPPtxG5nMp0f
	Jk6dyIN1svTRw9eZXjZJFyZaMTxRIi8GXbfN6L6oX8F1N3Em2huHg4DfcWl3IeSjklL7BiXqPJf
	9G/qOTjhGWrf8Lp9GqTAcFUwhktY736tgaPu3fKlTpNr0uBkDplvXc8alUas/qrZdugrH2rJLM/
	+AbpgHLZ/jWTN7k92JUxLLPAXw+Jd7Ml2dWfvHX/EOxTbeg4fIyML3WlMZoUeQLmfdm7G8qF1x7
	c6n1B9/8ijOgg3oW6zVdcMcen3NleNZzJvlZa7JkNgtT93QCHWjoKlP13sAJpkhjmt4okfgNYRO
	Sg8vE/DdNxsVpcNJTtodT5HqRaMUTZ3J0yVJyXwi43kC5ZFLOPrf4k9kzhZ2vFm9CoQou4kYw96
	Nx0Tq99j/DQunxQSRGIWpIL0B2wcyl1nI+jpzby3UguAt2fE9432d3oCjF1V0CdADqXsf7bGH3G
	Nu0Xhf+wgdFnGQYKfeRvqtbGyPqUkg==
X-Received: by 2002:a05:6a00:b91:b0:8e3:c5fc:8de6 with SMTP id d2e1a72fcca58-8e4ff6de794mr3685457b3a.25.1796830909352;
        Wed, 09 Dec 2026 07:41:49 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc579632sm1990442b3a.42.2026.12.09.07.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:41:48 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: allocate the charge_reserved_hugetlb pool on node 0
Date: Wed,  9 Dec 2026 23:41:43 +0800
Message-ID: <20261209154143.3403122-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
References: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 06, 2026 at 07:17:53AM -0500, Qiliang Yuan wrote:
> setup_cgroup() restricts each test cgroup to CPU 0 and memory node 0
> when the cpuset controller is enabled in the parent cgroup, while
> run_test() and run_multiple_cgroup_test() size the pool through
> /proc/sys/vm/nr_hugepages.

Reproduced in a virtme-ng guest with 4 NUMA nodes of 512M each, on an
mm-new kernel (d0d65ff2e433), running charge_reserved_hugetlb.sh
-cgroup-v2 with my four patches to this script from mm-new applied.

The script itself only enables hugetlb in the root subtree_control, so
the node 0 restriction needs cpuset enabled there already, as systemd
does. I ran it both ways:

  cpuset in root subtree_control   without this patch   with it
  no                               pass                 pass
  yes                              fail                 pass

Without the patch it fails in the first case with the same rsvd.current
timeout as in your log. With it all cases pass, the multiple cgroups
tests included. On a single node guest all four runs pass.

Not tested: cgroup v1, and a kernel without CONFIG_NUMA, where the
fallback to /proc/sys/vm/nr_hugepages is taken.

I tested this with the help of an AI coding assistant.

Tested-by: Kurt Lin <lylin1023@gmail.com>
