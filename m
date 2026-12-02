Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246517;
	b=pYrF1La6ngGTmru2KqPffY3ewIPFmJVUSfC4ehl5iCWRfEORPghkBNp5COK748/BfrEK
	 ToHQ/fBlFQittfUY4sLDhzEJ4ylEMBXXbh4WpXtU48g/DBDZ/QSFJ1gOX44sqDJMqGSTJ
	 aiRqzmEqcA5f++8An2VVFxB7mHXPn4AORjQ8xsfoUrW6Ai97uz43UUKmWWLv+ThWdj0/7
	 Dciwfsp6cMe3V7NVOgKmF+bHmpSfdPfNdxGkUlCcHNNLGemsd0qTOO1YzhEyfNbHWcW2c
	 TZaufnt+MH7GDVYguO/wiqZilbzCyVF7sbT7c2H+mB6v2kvU88sZSSzhcLNHhnllrnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Uey6Auz53GzAKDxGgMD7SbQX7jH5efUzgHS/FA/PLqw=;
	b=c4RbvVc+qIquCiYhohZqBL+Eld0bgbz4MLUiNt6xqAmscTamR6LPTIOLjdahwUNGIRMv
	 3ujyvTbYIn5Kr+v/11VZbcYWvXQKvzAoJjnBrn6KcFeMjzI21PaE7rft/4dXPLCy2ECmb
	 MkLtopeG2ByB7xK78ZtYAGiKdVejTQw2QqhuNHAcLeHmmdGDnUgPtnrMPwNqPX6UMxTCs
	 bHxYYpn3OHgezya2ZbxmqmOGgy9UUizkc9ykLAgg69lIlsYcPtWUDuCE3X2NUUfI+fWa0
	 wxZxFUmmM24Z5TAxurAbGALjEw+/kPfDLwH846W590QM0SEiujqgMGxqrhf6HCgDDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fzjHixRZ;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84264606A32C
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 21:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84264606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fzjHixRZ
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8c5408e418bso9875097b3a.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 13:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796246517; x=1796851317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uey6Auz53GzAKDxGgMD7SbQX7jH5efUzgHS/FA/PLqw=;
        b=fzjHixRZTr6cYHoGfHalYQYzS6zcb5ERsT+AL0VXMdQhkYas5Sc+AsRqWo+YiehQT7
         OVPJUFfzENF4zuAJqCebGs7TCA/JkPC9ZhJgPBy6QhiJ1EPguT8GomS4mWKScz8v08+B
         bYtbPwycAqaZkEKRBdTRFbTprR1iOFMI7JWZ/kCIp1u2MuYYW1raCZFlepWDGgKA3lkC
         ucLjBH/Ub3ARoVX57Vg+ftExzj2ZpSiixK6vbyNsYd9voI8PNZMi/zpdop4EDM9tzxuJ
         X6dNS8O1zY+p5xOacsJJI15NxPMDVgbu5k5opGsPOEvqYuxJoKnRp+J7BaMUIAz0daIK
         gzUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246517; x=1796851317;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uey6Auz53GzAKDxGgMD7SbQX7jH5efUzgHS/FA/PLqw=;
        b=YfO5D5XKlfYXjvfDqVBZiIW4icFqWecrYFqUE5pKa1btqPj96CjTutXsrg56cMqsqm
         zQ3fT5ppPN9Bgy9WZTbkaJa5VPcZwGLMJgArTW3EK9UQCssWKpP/RsDvSclP6fTA+Suc
         EUyZCzYggmIF5C3rktQc6urvsjkRIKMWf85NBCzaDK/cga8KUDLkbMyy37aOtWrd5uxB
         tzo2O/lrEvRTiNi7U4UUVEeRM2ZskUPVYRd1gnPw/MdJanH2wyxllsTbNHXkhpjKAMza
         zHURDKQBuWFds90+9tLmGsS2ZWwtYbWJg7uHpf35oMcqMBYmLi74bCdisH2jv4VCRyAj
         JTmQ==
X-Forwarded-Encrypted: i=1; AL+hErFfOHVSD/M9ttE6ZXdAeV5p05c/hfVXYpf0G2hOSNCyF+EpHyPgtHKxsCf45ArUrCGAvEXdIFbQ6e5eIXup8fw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RCFGv756sbHyCENoI182pC/FEc3pCr4NJSzCquFIvqiNNyCJB
	xh6VsYgp3NcIQCGOQD2wnu30/YZBhdpBJ0vQAo/UCqGjTW430tu2hogDX8YXaAWt2f01Auk2ZLK
	CXw==
X-Received: from pfar4.prod.google.com ([2002:a05:6a00:a904:b0:896:c545:14b])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:8c81:b0:87d:e8a0:2389
 with SMTP id d2e1a72fcca58-8cd83960b2amr21450571b3a.21.1796246516377; Wed, 02
 Dec 2026 13:21:56 -0800 (PST)
Date: Thu,  3 Dec 2026 08:21:49 +1100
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
Message-ID: <20261202212151.1288936-1-tweek@google.com>
Subject: [PATCH bpf-next v2 0/2] libbpf: Skip host /proc/kallsyms for typeless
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

Patch 1 short-circuits all EXT_KSYM entries in
bpf_object__resolve_externs() when obj->gen_loader is set (dropping the
now redundant obj->gen_loader check in
bpf_object__resolve_ksyms_btf_id()), and makes emit_relo_ksym_typeless()
ignore -ENOENT only for weak ksyms so missing strong typeless ksyms
still fail at load time on the target kernel.

Patch 2 adds a test_ksyms_strong_typeless light skeleton and
ksyms_btf/strong_typeless_lskel selftest verifying that light skeleton
generation succeeds for a missing strong typeless ksym and loading it
fails with -ENOENT on the target kernel.

Changes in v2:
 - Patch 1: Short-circuit all EXT_KSYM entries directly in
   bpf_object__resolve_externs() (removing the redundant check in
   bpf_object__resolve_ksyms_btf_id() and avoiding renaming
   bpf_object__read_kallsyms_file()), per Alexei's suggestion.
 - Patch 1: Drop the Fixes: tag.

Thi=C3=A9baud Weksteen (2):
  libbpf: Skip reading /proc/kallsyms for typeless ksyms in gen_loader
  selftests/bpf: Test missing strong typeless ksym in light skeleton

 tools/lib/bpf/gen_loader.c                    |  6 ++++--
 tools/lib/bpf/libbpf.c                        | 11 ++++-------
 tools/testing/selftests/bpf/Makefile.skel     |  3 ++-
 .../selftests/bpf/prog_tests/ksyms_btf.c      | 19 +++++++++++++++++++
 .../bpf/progs/test_ksyms_strong_typeless.c    | 16 ++++++++++++++++
 5 files changed, 45 insertions(+), 10 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_ksyms_strong_typ=
eless.c


base-commit: ac69c149f965b55e85798e516cb66e2bceb63f00
--=20
2.56.1.987.g2ec0ab4260-goog

