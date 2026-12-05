Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505591;
	b=WSmvs4h8tRqnOeYbc/fd6da5o+a3nRx5HqMz4WNBa9DVmoQ/c6FIeE51g/ne3JGhzZTT
	 lKl30GcPL1L6dFzfCyB2gFFSEmNwGWyzRjw3PRnd6SNqXaahnxhcAf5SkC/E2fvOqAT47
	 NqkjnHiHWZ7mbDrHSxzSbAI8b4jh9xjUifU4YS+7FPmfjq+iuIJQIy/8GEZfaiHChssey
	 sKjXEswbknrBFYIKyEuUETW/Niti0RI2DzoOStUFr4jjR1ybCe4YkZzVVwM1Bhno7kMa+
	 KlQ9wroqWClv6XeEvESJX9PbwO8W+NpyrLwXqZPVPJXwB9NRe8gQ4Gfxrgz970yKyqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qRySX9EQOAZbMFWnnaeVjUA8rHsCmnJ1GS6vQMjkgZQ=;
	b=XqlJMStFA6Mm9/2LxOWn+dOiHc1MGbjWV0oBhZAw2WkZ9lFjNvYDBdAUGQGx6imWBsy4
	 LT1IvjvrAPJ90iJp6hvf3J5wli6kBWUgod2W1nlkveDgMFes4a6OHYQWZRfOa8p30mxoR
	 NBnMy00AJ8yy3+i1zfmSe7+KmS61zawuOAml3Rw7pC+DixYYY0h6j23ao/qc2PnZn+4p3
	 H5ZmCQGvCIsWISfnipBZiy4CwE9SNdHeH7Pir0zx6ekE1kShpEwBzpjbmn3LpqTFOw67Q
	 wl6uVwBXuZXUHymzOfukroJ3jJY6Cl2Ae9o9iwp4ZnhvWAP3Lbhr+WMOdq4bGYqzyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvgYmVhY;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743A5606A334
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 21:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvgYmVhY
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a9be758734so1673284f8f.1
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 13:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505590; x=1797110390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qRySX9EQOAZbMFWnnaeVjUA8rHsCmnJ1GS6vQMjkgZQ=;
        b=SvgYmVhYM779ZSHyKmlc4tAzzfHQ7JuZ0A3efuxz3VzksEsinIzRhNVCfeFzD92TFc
         jPhDU4MVFt+nU+UXvD/lmH4R4wEdkc+V5QXtEu3UH7uW2NJmxhHuCzLFCk+4fUERysPO
         6vHGbgrLNWp0Z1CFJZEsApt4DgQ1ocKWL6lDmdI7BQn1bRQ+Fzhb/wvYqGL8XPySMW2P
         AGiVFhUZLne76AMu/U5AMrJxdU8ptVOF4ugFJ97gWW8Bfkj5vCFY1OYOHBNeAVgpAGIp
         k/w7KZbHT1w0tZXJWWH7erzQhsXEEiiX+zMrcvIVSmutA6qv0HuhqCoe9drAJBDjQ9j7
         OtCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505590; x=1797110390;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRySX9EQOAZbMFWnnaeVjUA8rHsCmnJ1GS6vQMjkgZQ=;
        b=NEqiuZ98ENohpeKjHbWeF+w5nSEygXDck+my9fDxkmumFSBFWkjTnfazbe0dVZFLuR
         F4HkLicFbNR6cI3DZeguxdya6mJQ30NHTGRXlf20y7dsxFxXD2Z0uORRyrj7imMve7bP
         nQoMZ8EAWlE0bWbejt6RRbMw7ySm5kNrXDIv0AKSKYFNtmeUk6NzuE5DUBBbEpfuPisd
         jGRLukDiaccc0Svn8Deny6xzn5SvOhhP/ufp+45qwWUJTRJjer6xQkivmBecVYSmf7eh
         uIgkWakhcWtoAcaDLb478nrHryfN8KU8tgi8iES+AY5rXbEVJwiLqbKwI4gbzWoIQ8yn
         2MSQ==
X-Forwarded-Encrypted: i=1; AL+hErEVMUNY4wXGYujPT2SXJ6Q2qLxuIrsRg5eXSRTkW7cunMpslhMufGlMbWcKmwiMD7fmhaVruIRL57xam3gdvak=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG0dj2K32TZCl2Y2ZYw7KODNEDZQXSlvkfuNEx40K63QomZVf4
	qCo8rxjVAXkK1O2eJFAr/0diApKo5J5EkQ6THViNBITj5a2sk1Tkm1YG
X-Gm-Gg: AZFdTZfO7RRIPJmuw6+UhsLo8zQeX4bL5nMk5rAixN2MozP6UAsdSSPVoN4x/k1WrVW
	CuxAt5/QarQYKPIq5AIZt6BGo9iewoCQkN6bXhxIH9rpnZGYVks9O0OMHk2nz4PpAd0Mc0xMJTr
	62xztwP8fhWVoaWN5dzugZY8Pl5JdejfHKouzPbQC4a6clwBJUyH959/jXukKUKJxW5dE4/AKDP
	EjvNYtdkwqWabTkdTuO/oSeGl0fEX0leLIwNi0mksyQ82NSoY1Vyd3QY8qzNQSabKNBo/fr7x5U
	61mwhqZ6sm/gJFro0UBm1gulXGnf4tOf2IHpV1CrNofUBC9GVLkcuJk3Cijyk5rWh5zzP8cV8t9
	y+df2PvX2WI/8LmVAeP7+yK+iXGbHJhJNxzxhlXX2woIJhUf2NzjJawf8WShb3WCAo23p+l3WYa
	7JkgHKkjt46R+l+LbIA+lS/7BcoNInVzxWlmFstGa0gRQK0UDt+ofX19/5BFT5raMTK7sIOC3zq
	Ojg8Dzdh+YmIDeYWH+hCGYukmaDF/VoetwSYMwqFErbXvBFj2aSkDpTQNz8JtPFoPHnKX/vZ6Cm
	w48rnt10CsglOVk5vPrAo0Ti+DS+Bay1aHPfPPYuIHB3TKZ84DbO/A7T6WsnLHXwRx823KsrDyz
	gcPcWuo3lfJBmMg==
X-Received: by 2002:a5d:59c5:0:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4d1ead4ec03mr12947966f8f.42.1796505589728;
        Sat, 05 Dec 2026 13:19:49 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm13423061f8f.3.2026.12.05.13.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:49 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf 1/2] libbpf: Fix elf_resolve_syms_offsets() for binaries without .symtab
Date: Sun,  6 Dec 2026 00:19:38 +0300
Message-ID: <20261205211943.859833-2-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205211943.859833-1-mehmetozkal12@gmail.com>
References: <20261205211943.859833-1-mehmetozkal12@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elf_resolve_syms_offsets() looks up the symbols in .dynsym and then in
.symtab, and skips a table the binary does not have. When .symtab is
missing, as in stripped binaries and in the shared libraries most
distributions ship, the -ENOENT that elf_sym_iter_new() returns for it is
left in err. If every symbol was already found in .dynsym, the function
then frees the offsets and returns -ENOENT anyway.

As a result, bpf_program__attach_uprobe_multi() with opts->syms fails on
such binaries, while attaching the same functions one at a time with
bpf_program__attach_uprobe_opts() works. For example, attaching to
getppid() in Ubuntu 24.04's libc.so.6, which has no .symtab, fails with
-ENOENT.

Clear err when a table is missing; the cnt_done check after the loop
already reports symbols that were not found.

The fix was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author: attaching a
uprobe_multi to getppid() in libc.so.6 by symbol fails with -ENOENT
before this patch and works after it, and the selftest in the next
patch fails before it and passes after it.

Fixes: 7ace84c68929 ("libbpf: Add elf_resolve_syms_offsets function")
Closes: https://github.com/libbpf/libbpf/issues/953
Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/lib/bpf/elf.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/elf.c b/tools/lib/bpf/elf.c
index 700c3911a..a1fb64e7c 100644
--- a/tools/lib/bpf/elf.c
+++ b/tools/lib/bpf/elf.c
@@ -438,8 +438,11 @@ int elf_resolve_syms_offsets(const char *binary_path, int cnt,
 		struct elf_sym *sym;
 
 		err = elf_sym_iter_new(&iter, elf_fd.elf, binary_path, sh_types[i], st_type);
-		if (err == -ENOENT)
+		if (err == -ENOENT) {
+			/* a missing table is fine, cnt_done decides below */
+			err = 0;
 			continue;
+		}
 		if (err)
 			goto out;
 
-- 
2.43.0

