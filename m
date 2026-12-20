Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802882;
	b=I08Z3XIgJxA4F+RInFsDSweXcvQxqXn2ngg+fSLs9Vbt2nP08KkMcWBNInk/7bgYR5uG
	 KV5DcNpOMEfPa15zrUfPdcWBe+VdHFKfki5wo8BDbhQcdXyZtBOmrgE2voUyN9yA0mhUP
	 iHpX5N9ikDaWUJrdVFlOhsUNg+3q6/eKrghDhLr2fyS8sYRVURCpC2l60zgP5JhBvFUrs
	 TLIIB+31olrFWlprpeg7eTqBztLn/LtTzTgYE73jgLA2xA38ZB7kEUL9tjsoFNLbqBRYS
	 kSHBxHAME8IViTDlJdPZzeJdAU5tq6wnH+EOt1EkIjiwSkcaV9kGU7kNdCfJsuPdXAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
	b=NCAQ5zIkBjXlTuz96LAzMBayKJm7q0Hp+SXNZkfITMrS8fJFT+8Ci3hFf0LqDlbGwBiU
	 BKuGsr/bsVF3fzc/8BzGnwJbBANHHMRw1/bTI8NZfLlJ8VPOWYaRRQq+/WBq1LfPsh8N7
	 v55mZmu56HZOILXk9Nf6zWnh7Me9/DSoZEYLJM+0/U87sbCzEqDX/WT9LzEEfCedZaS5E
	 AED450bVFzRlnlgP0jUCUGJHPb/Mupy4GQs9FMJGWdVOiJgcQOSOmTgNN82gzQ07wk8hi
	 F6QXYZQd7l4fKx0kK4e7xjRvqrduQBtEH6rKSoHYUU5qNp49dVC3SmV6tiTFqvSnZ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=seCsL8ei;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA52606A33E
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA52606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=seCsL8ei
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2717722f8f.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802880; x=1798407680; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=seCsL8eidlTnPIo+/KKbzFvgSfZQhshhWhHNAUwhp98ID5LMlqX79VwNdVElPjEyQl
         AEce+Vk94/LGf4abvHZ1bvAEkWLU4VVB3e8HIs+9AZ0o1TlpkaGRYDx2se2phuJxJTxV
         sZKlIkxptsmv33vcf5t7CHMBN5P+HqyJMa78g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802880; x=1798407680;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=J7lcjY3BHaaNE++7pEOK/Lc4yuKXUcd/r0bVIjFZqFNKckXlHIwJPcalSAczDfa/Mr
         ZBxO1kXG2gNQ8sGEj8rkXajE5R7VLTfQtYNYVwx2RWQTyLfSTLFFVKGr9s4FeIaWaGhj
         uIjpO5/Df0qZIm3qfmxkejzbcIz0Tyr7rdwWAfUzXm2YbLn3slFPczC1KIcF6yTz3/z4
         9EtjiLAkBiG5xaSRn8dB4kToF1ALHLKri5YLfoqJG6gjtR+narFdEQj3IqblWjarFFlk
         oUIKkxap712+RPiFqZllQ+hxVIMN2H2ialnVpMZk8DOLhF34yb6etT9Dal0GOKkHIEO1
         DxNw==
X-Forwarded-Encrypted: i=1; AL+hErGP6BZuH9JTXw73FMQ3MKcC2SSqOR/O7v16S98FwxG0C41ZP9RixNnai7HHQFmL6EYHuM4L9d83U+Gxo7mvb9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVeYU2IQBxVgHy/PIMhXyPd8KlUOlvPeXov2CnKlrykSO18mBo
	HIUV9lj0JVfABCJwlsIa4o5Dphm9f89VI6DoBoEXnVwbDwYa6uZT0JAdvXdK5legBkA=
X-Gm-Gg: AZFdTZeqP/NgqwerYThX5R/VGDOHYkgbBBjxsK3QTADsveAKhHTkl3mCX6lc59adBZT
	Y/BcuzKG+YF4V3/ckY5SA3TMWQ6k6JQ1lUcf+cRc/436+1sJ9XDqzJZK84HRaMsQ4tgZMwmti1C
	IDHkrxZA/NCD6s3nSUi9s7AqiZO7Wb0vaeD+5mJJ0ZgLkH4+J1+QcY1SodLBo9cqVfxb1epYyIk
	AnZBoie9JeOx8js23EnHPQi504HJqCgVj8uMBfe5Ic6gb5Tq19GH7jCBp3zJ6gFRLGjhVgz44SA
	JH852fNoAiGD3NxZN+xGTpUiGAu5bexmUqZbGuUXO0tY2584HIOpz83pk3e6PzDTHlbiKJRbOnE
	2IK0aoLClTkg2BYGPT3l9UmRNqCmhaT/KsG+kOjVr0RqIApNRtB9KdFGtPTgTG75EMHgMyJKz24
	TTNHaHbnrdKhS5heQN8TiLyMznJ9DPUpj5BQa/mqmxmXAlKBxFTId3B6x8H4Zz14gedkx9ccGr/
	9354J7epGcTnxLIYvkbcGuKw4CSEYlUEl8/L8GVjRHDMucGJuBDKTjSLxJEaNgk6PdEz/pentyo
	xpLZkqdlFQj8O0RZah49qfeVYbwBll5h3d1X+S6/63dPiJ/tXQRW41lgS8Adj4Hy6wLPFbbvp9J
	A99ZzR4PXeISihs3OtLppLBFqrHm1WxDmCa6hO5YJVaOBalACZ8V4w2FiMGuiF/8Elc9UBVSHMc
	NvdXWZs5mI1Ew1hlhrs93FMN3z7zcqlZRFPvSQRXUCuQbsNHhKUBIbN3EbuBRsr35WU5UFWTpqM
	lUQ2r7ixOMZ0RPmiq//lNQdsBs0ho3pIMLBp1CtVKw=
X-Received: by 2002:a05:6000:1842:b0:4e4:4cac:421e with SMTP id ffacd0b85a97d-4eef7293e85mr8905828f8f.46.1797802880201;
        Sun, 20 Dec 2026 13:41:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm4709020f8f.37.2026.12.20.13.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:18 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:16 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1

