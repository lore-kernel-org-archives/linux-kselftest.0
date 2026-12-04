Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367573;
	b=Fg0qGGe8kjqzrHQ4czaNoKypzxWUxHrkgkmSoS+EBpX3hVXVCYZn6GPZwQhIWyEr9ljo
	 gnO7fcSzqtwmg05IwuDKqjsr5QjResWZAHC/jwnFJRCfoWzXvHwIydZRQ76kyOhCFMSFO
	 rtxRzD75mBX2UQkojTHAIW+quIxIsJ751jFKM1aN5JzgLQBobni1HL7X+WgY6i6hkqS6c
	 rziRpV1z+LCqGbLKqtDaadt/ZBS7t8iX5SkKw05T7UMS3Eb0ddSeqTVMQd0qLa/qMHDvw
	 PHxksH3yi6dm7v/9C1kAC9hBJSRvhFiajKxhvWjaGeE5oP5L8vR1RdgJi/Z7gNoMs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hD2NzdPGyIQwXZpl6wIdCwyySBbelWBExv+HToPA+rk=;
	b=2niQ6HNYEspEZOVcKAQIPQO80XU2nF11oEPHsXXgktPxwZSjhtWEU0mwTdeg1BfQzUJC
	 to+wqGWS4QvHTJRJxhum0tqjT+yzH8Z8JqN177PjfjXTaaqT8L/+uaY3n9Za5BN6oGsZH
	 q7Y+mgh3UKOv8PerOQJxfINs+BGl3yNda5/knxafu24xRWTbEPTJcnbrYdTl1zI+J8FhR
	 dS2mlWXVBGZwgP2ND9toUTyJnZIPAsO3V5mNOGhsHNer8V8TemF/I7aOrmOB6swpheXbz
	 m5qWWCWXvDpY6wOTbx5pMt+mglRdK+kRPttlaCZbWhNekQJy5iQ+jkz39s3c7Seu8uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fqg8uy6v;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C48606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 06:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C48606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fqg8uy6v
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdab938dc83so284033a12.3
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 22:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796367572; x=1796972372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hD2NzdPGyIQwXZpl6wIdCwyySBbelWBExv+HToPA+rk=;
        b=Fqg8uy6veRVQ853V6THesw6zzgSXbmWqLWjce4jYCBXtMkRoySm6fJOH3nkgjtgKx4
         4G0mLw4Ct/B2Chb9jtNHw5bgm5+2rkcLCeHSaSshwG40TKWwFpuahmyMKCmwxY1UveGx
         0zZ2DZz6tNrmkCjljq9amEjqasthUx3odnVflcjIQ+eNtb4m23wiDjO4ncFyaGUXYgW2
         qS+37tnSvMfwkWguLTV2GROtYdwnx06/pEiifjxxs2RXC50QiRr97fkO09lu0dKzRs6l
         5SRjttaTp0VAOyKxRzFZ+XJzBw5lmn404zCYEvXNsalE9InCCZBqjl9FENpwk9+qxPOD
         8A2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367572; x=1796972372;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hD2NzdPGyIQwXZpl6wIdCwyySBbelWBExv+HToPA+rk=;
        b=HeB5AuCr6lRhMHn3LxWOxNLn+v7E48dB/00riD7NfKoBNOOk3w9dbkCyxMDcQhNbkz
         F+6UWaOaFyv4mUgt0wvVqrwVC8c5SPz0ClQpYdCVdeD7nZOR6A+SX1b8MRlLDf+t0wTJ
         20PanXEeroS28vSj6OPLtEKylaAq1RpemwVRord3AsAAtY3idi7j61X3Ot5KeMcPdORC
         nfs8S7/3a5fH0eNZafWIrl77Usk95v+GfbsTc3CLEbka7MwBAqIrKF8ACiwXQxKNL6tM
         7NnQuMVzzXuG4ADhu6xE5R7zA2W7/624szT1QEnnban+PnO7/xapFj18zef+A+ZEq05o
         iQgw==
X-Gm-Message-State: APuU4Z/gb5Hc+x9Yd+EizKJBNOIRsWWElHWBcOaiJg9QdhTRmoIHeCqP
	xwcsnwvfIa7TmdU53COlLScfRpCY5CauyJre3vQ2OjJZTdVKn5ZaVEJL
X-Gm-Gg: AZFdTZceha5tTXT8qYyIfIJZfbDYoSvo322TN3hVuFfSAGU24hdZZF9A/0Q5EJW7gBx
	tvZcvZf+6Qx2de6R86PDih+qDql4Xp7Uhvj7sF0Kjg7rnsq4eMbLp+kuPIxp15wTreruh+xxhpn
	bKqUdeDm7ID0RXSNq1+oU9tcfM/+OybTQPmd+RFbpU1r7VzlyRYCA/UZPZXxKgDUku93AFMK+Tt
	iAGY/gqQA9lOTwx6jqgBIPzbFmFB+LwNRaBwbhXuMeZuOah1UcxKlF23iAmHG36DoGallgW5ice
	8CPwcBNq9JpStm4Y+R3By3ebBz3F8cNuchpqsVIbARugJKgflu2VDObeqHIRcOGjhSyVlnBa/W/
	CVUAZvxkoaZX45NrmoxlMOgHyX39wPGFLwIWC5cbgrzvguyCurVGDa570qAGeIBobFZ9iXo7tbw
	7ZnyKErOBK9R/xzj/7Vy8tlIRgO8WbZx7P/FEHCfqg1S7GmpLX2pyzNrrCP1XdvxxLNzjXn25xE
	FpOkvYjztJELxzpnv9bkfYY5PUQ22vxjkVYwBtu6gW0aCnpPrH9OMmW/px4BmmCj5t7wD3I9CvN
	jZBK1qTXXhZL3LxkVTiuEtj4xvxufOmyyw==
X-Received: by 2002:a17:90b:50:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b5e060527bmr773752a91.27.1796367572040;
        Thu, 03 Dec 2026 22:59:32 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm846019b3a.16.2026.12.03.22.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:59:31 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	ast@kernel.org,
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
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	deso@posteo.net,
	dreamer <dreamer@dreamer-R7000P.localdomain>
Subject: [PATCH bpf-next v2 0/2] libbpf: Fix CO-RE integer type matching
Date: Fri,  4 Dec 2026 14:59:04 +0800
Message-ID: <20261204065906.1256-1-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

From: dreamer <dreamer@dreamer-R7000P.localdomain>

This series makes CO-RE match equal-sized integers across compiler
spelling differences and fixes matching of plain char when its
signedness differs between a BPF object and the kernel.

Changes since v1:
- Target bpf-next and split the matcher and documentation changes from
  the selftests.
- Follow Alexei's review by accepting same-name, same-size integers with
  differing signedness.
- Extend the existing type_based___diff and kernel selftest fixtures.
- Put the opening delimiter of the multi-line comment on its own line.

Tested in an x86-64 QEMU guest with Clang/LLVM 20 using:

  ./test_progs -t core_reloc,core_reloc_btfgen

On bpf-next with only the test changes, core_reloc/kernel,
core_reloc/type_based___diff and core_reloc_btfgen/type_based___diff
failed. With the matcher fix, all three passed. The complete filtered
run reported 3 tests and 158 subtests passed, 16 skipped, and no failures.

Codex assisted with adapting the patches to the review and validating
them against bpf-next.

v1: https://lore.kernel.org/bpf/20261202141620.366-1-denghaowen59@gmail.com/

Haowen Deng (2):
  libbpf: Fix integer matching in CO-RE relocations
  selftests/bpf: Cover CO-RE integer type differences

 Documentation/bpf/llvm_reloc.rst              |  3 ++-
 tools/lib/bpf/relo_core.c                     | 24 ++++++++++++++-----
 .../selftests/bpf/progs/core_reloc_types.h    |  2 +-
 .../bpf/progs/test_core_reloc_kernel.c        |  1 +
 4 files changed, 22 insertions(+), 8 deletions(-)


base-commit: 988a2b6378e65021d5d1e4a001f5005f5bfbaa54
-- 
2.43.0

