Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171568;
	b=YH0P3BKqIBcUiVdCfzlbCfYhca16/8VVC6L2I0g8Xddr+pXVhF6dyE6nUlTVCCowVN3R
	 dFL+ymyGNcBEYx+slbLTEyhziHY9O9f+rfuf7swaPxnfHvZm+2N7wG3bEbfs2lMfX+aSo
	 vbfKMGmBz6bMn/jzI/l2d603J6ga/VlFlwovOdBQo0KgFsBTe/kglXaot2BoT3Hkd+S2g
	 82iQEFOaX2E3E0NqtfWJ+7UptLi0X+Ff5oJHWGjFNZCgFmVFqO5LgZwFQCokDanHFLEPy
	 Eyu10Iu4GEajGLYiL9JbxsskSgeRom5e4I2mNZgc/icbu/42SIeeD5nysMBhrWVHcJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=foOnMgcJmTTmuwUX0M7FXgDSzmzgxfdS8K7ZKGHHSak=;
	b=S9GUL/58Bud3PEKOWN28hBs7AhFxTE5pRBuBtUjBtZ4YENt5F658GDKwCzyFWTRuVsw+
	 4qscsJhbqFTqAeUbsOdtYojjUgJ8ngsbuo99Im+/+25uk7hvBwWXfU7VgDWQZSXFCdKNl
	 yntwtW2eBlXW5kb6+/cdT421Xfn868ch4qViqxwTx0B0M8k681brLiZkc9eW9GL4vK75+
	 /8j/Iqcd/BHe8n7JFcdGS4seUq/KfftmOql6CDy/Q/tF0b3iyRCaO8QlN5Sr1GG2fMfUH
	 7dwJAyQHYhLeG35TSpKxwEczVY/YdK/RPx9w/AkO2BO3ZrUoUBP83Y8l5NIG7d7M9uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T7M9tImk;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469E7606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T7M9tImk
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd3b9e70f88so7501887a12.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796171567; x=1796776367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=foOnMgcJmTTmuwUX0M7FXgDSzmzgxfdS8K7ZKGHHSak=;
        b=T7M9tImkRKoA7qj/GUUj3lyb2+Q6iVw1iQb9LPDF15Hwqm2F3A/i4onPQ+yqmst+f1
         5f5tseBHO4Mk45jig3odW77CDoR7Tp8Ge1KiGEbmAMtxpjQWpj3NfdHsaFDkzrfppa5F
         L7QXvQkjB3ReZ8JP34bTr3bhsdU36BMvgTUePz9mfN2YsFzox642W/WdW8N/N+XwXL23
         b2dchY31b/fyniU/t8fGv96STjxsnNpjcHAEA9v4Q38XO0wcyDwInJy1oHSgK0p2hwSH
         DReAsYSMWqdbpMz6zT5wVn1VDViWlBMTToJHLwARCYxFsbcqDHSvJj2Fwy0NcVPPeWy/
         Skqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171567; x=1796776367;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=foOnMgcJmTTmuwUX0M7FXgDSzmzgxfdS8K7ZKGHHSak=;
        b=d+QBgFXlxhTT97GmGLCoTuY1y4JGsyH0T+Lctraq2qAZUjk8lJkdP4++0wReNcqq2e
         sIA2pXmJ1AgxTT4nGj+z4zoTf5pgHUMXO6hfMmaMzvAIb/5SJkFdtCkWePVwYxunAYT+
         I6chlHZtAmCq2Ht7SSPkGg4zo/ybqCLAI7RJYWyCVOGureXaaO7VUqI2IHxYmmsI+ANo
         3IjfP36j0ADN3fnTzPYyLZhR2YoyCDnj6bfmvo1Vz5qVfnbIl97WgaalkG2anH4rg7SO
         Y7I3QIV+FzHGJ9LT394vH3gPoz7LwLA+h/BtGvBWDeH6pCbMgZFaUveKd8KTa9t37ops
         XO7w==
X-Forwarded-Encrypted: i=1; AL+hErEPVsxTC1acodnt6xT213hBmPfyTqgBLlxSs14op7t8oRZdHNLMJjOWyrNsJ+cQXBkMF3E0f0NA491zTIgwGQk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+S/TNBLfL7PYq0NqpKUdoYgUY0zYEPSOm1yHFq4ABD7bVH8lt
	uNnqoYmsjFKRO30pzASQdVIFnCIhUtFDKhSoAbVcKcKVdh3H2o4xOFfqxUSvfnpf8aIzyvI9F4w
	ItQ==
X-Received: from pgcjt3-n1.prod.google.com ([2002:a05:6a02:8b03:10b0:cd8:b4f6:1c8f])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:4308:b0:3e2:21c0:3dff
 with SMTP id adf61e73a8af0-4014e7557efmr47284253637.65.1796171567214; Tue, 01
 Dec 2026 16:32:47 -0800 (PST)
Date: Wed,  2 Dec 2026 11:32:32 +1100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261202003234.2630157-1-tweek@google.com>
Subject: [PATCH bpf-next 0/2] libbpf: Skip host /proc/kallsyms for typeless
 ksyms in gen_loader
From: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Siddharth Nayyar <sidnayyar@google.com>
Cc: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

When generating a light skeleton / loader program via
bpf_object__gen_loader(), libbpf is supposed to defer kernel symbol
resolution to the target kernel at load time rather than consulting the
build host. Typed ksyms and kfuncs already short-circuit on
obj->gen_loader in bpf_object__resolve_ksyms_btf_id(), but
bpf_object__resolve_externs() still reads the build host's
/proc/kallsyms for typeless ksyms.

This breaks offline loader generation in sandboxed environments, rejects
strong typeless ksyms that exist only on the target kernel, and leaks
host symbol addresses into the generated loader data blob even though
emit_relo_ksym_typeless() overwrites them at load time via
bpf_kallsyms_lookup_name().

Patch 1 renames bpf_object__read_kallsyms_file() to
bpf_object__resolve_ksyms_kallsyms(), skips reading /proc/kallsyms when
obj->gen_loader is set, and makes emit_relo_ksym_typeless() ignore
-ENOENT only for weak ksyms so missing strong typeless ksyms still fail
at load time on the target kernel.

Patch 2 adds a test_ksyms_strong_typeless light skeleton and
ksyms_btf/strong_typeless_lskel selftest verifying that light skeleton
generation succeeds for a missing strong typeless ksym and loading it
fails with -ENOENT on the target kernel.

Thi=C3=A9baud Weksteen (2):
  libbpf: Skip reading /proc/kallsyms for typeless ksyms in gen_loader
  selftests/bpf: Test missing strong typeless ksym in light skeleton

 tools/lib/bpf/gen_loader.c                    |  6 ++++--
 tools/lib/bpf/libbpf.c                        | 20 ++++++++++++++++---
 tools/testing/selftests/bpf/Makefile.skel     |  3 ++-
 .../selftests/bpf/prog_tests/ksyms_btf.c      | 19 ++++++++++++++++++
 .../bpf/progs/test_ksyms_strong_typeless.c    | 16 +++++++++++++++
 5 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_ksyms_strong_typ=
eless.c


base-commit: ac69c149f965b55e85798e516cb66e2bceb63f00
--=20
2.56.1.987.g2ec0ab4260-goog

