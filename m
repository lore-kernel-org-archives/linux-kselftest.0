Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505590;
	b=pC/MEFVKKB9wnzsipPXGr11URIdveR+S1zcj92rY7Y2F+vZpqy8GxadT03BdEv53Yol8
	 +L+mAxBbP+gF7SA4Y2MFke45rLBvotgTeBem6mJN5unYbxiv9KUW48qWUYCjYYeIJRviX
	 OcEx9xGckFH6kF/SrkXZ1ncw56uxHLFFLj5gveYMT/ALnId/AXA2+7cs3UDmrflavyJV3
	 YBbGhJjLZDcHmfwbQendJKc+jyZs1SANhi1d0ZszBrOYaKP8bQ6NcWT2JlWRW6KiQ1nNu
	 HB4OPJNFmYWDN0N30pa+qWK8z33kXr8QPalsv6l+BlPUcqwFy9qY3a0Ta+NKvqu/vTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jv3pDkE8BAalfI5c4I6CZenaUp+IX5u1MhF5ZzMKNGg=;
	b=4TOLwjn1BOWJPpmLoTArL8gDEWcykGQXfBGDRWGVOviBLYGTdXOkKhq4+tffWx+6laV6
	 knyU21P9YmGexSWXeYGNoKEC0i3FssGh+89c1WYK5cF0L0WD9FJofE3SlHR7MUgz4+d53
	 EhGuirk9trrv3AMEwqGQlSdwm9gAfoJbGG/iv9Qo/LMK1Qwsoljq4emWX7+v5Y97EA5z3
	 RwcL34CfGfok8g4YaUySe8cmfh9g+51gZfLNC404EZA5PDgzQw5RlGmPogmYb7yxy0zer
	 UcFxSEcHUZusUfY1kqGndpjRs4zECd5JfaJaAvWI5VC73S2JkSonihq4DaST0lW5Xzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mcblQSG/";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119B4606A31F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 21:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcblQSG/
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so15433555e9.0
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 13:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505588; x=1797110388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jv3pDkE8BAalfI5c4I6CZenaUp+IX5u1MhF5ZzMKNGg=;
        b=mcblQSG/9mzp2W3zcYbxKzRwl3P7jNtrUOPSmZ92IqKPZ00WBAwjxGT2apX2OF3eU1
         fKVnjzrAyvRRwym6RLhBCGIWfLCH2ZoW5lf5CfiaqhsGIUVt+x0UpNrEM+AsG/9jciEd
         ylvE0oX+txRwIgHYi4L76GvxOWPlJjCQrRrYDIFgcv6NySCpQkYuekmADfmdwNUYPopz
         uxXva1kjAeu/+77I2ePJGbnvPOpAloi0tVHSC6QfHHJhN6I5+QYycwGD1jG91/EoKNgY
         ynjeVQh/GhWTixaCMBAuw9Xi2JTzj/clMi4Of8le2T8So+xkqdufn8dTk4EDmz31tfaO
         p1xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505588; x=1797110388;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jv3pDkE8BAalfI5c4I6CZenaUp+IX5u1MhF5ZzMKNGg=;
        b=gesSWi/JohcdVt8mJODUb/nGbDXzw3KR5oy0+yK43NXl4lt5uqh83+TEA5bpdwHMoe
         EgGdiJ3AuafZB0976s9VGbH6OI1hBrnCIpgRzc2ZYqGtlBcNt9wPOxmSuH2cnrWXshLn
         nr7yAHL+iNmWn5KkWFnL4oJlTb8ERYTH7t1dQ0S8AxgeKxozrROvpcR/XzezWZRTO4wm
         XsCRXqDc+I6uRlHSz2xsjIXIpPORNRwO5YyvvRKabS6fh2lH46gb51fYikX+npTKjtfN
         WmJwY/ww5Yyr+Qhsljumrn7l8E/CdRCX8cqr6zb9i4u7L8GO6xK7eElAgnxzrtF9nLgm
         xKSg==
X-Forwarded-Encrypted: i=1; AL+hErFVsQ6QeIAHZEuBIGuNlT9KtKKNOMIZdXyxLPlA6VFUzamr0t890uj01Ei4mQxZkiQwhr24EymH4YHmdVHzU3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/lqjBtMqRtuJuaVVvk5mbShYo2nLlCymNmYesrRVaagn5OAvu
	PRGsaIPnsC6TjPGup6HDxXA39NVZS9GmYXt2lvpyJvMF8/ZWbeQDtppa
X-Gm-Gg: AZFdTZcIZqqNa7aW5gi/qWVe+nV3Km+pZUpKCM77oyqD8x2LnHhzoGLCpOC4QYoEMcq
	oXky37kkpws9HRNFiH1Xq+3hiqdZbmVA4mDZR8VHmEADw0tfXjLpTxEHBqiQ/fvQeBMU6Ylryrh
	e2rtFL8epMxM9UI7uKAKvL0uq3vQvNm3vPfb9igcJfqn16Fk2+0/MSXEI0Sq1QNax75Kj0FF+qG
	sEisfCmI9yL5iKtRgKZh8A5pEWKmh5touQh+E/qzGJ9IAkliMzvS4fsnG/Ddf1LY37PspsfKn31
	hkwZqdwPALwA/lzgtfbERZIOy8NYdHzswZgU3XTFdT8QYFAQINVUQezZQZ8oqdaY3VJSXr4iwnj
	8fyvQcIIAu8FmKwENm3GRa73PQXoTcbFtyHk4/xbSIUR4c8BSahJd7hsm1mPp9UIHVih3SPPZoB
	JcoPNb01kAurxSmZRUfB7l24CT8vyd7exyYneeVvoPzzKwLyz+BYoivAbkK83jyyBJ2V6yZlBdG
	itemG6Q7znbxSKnaZkK1VHzbC/zdMmLHgeLDbIgc7PDrp2vyfx4D0lQP5ypKF8+WeM+NOK1KeCr
	bLhwXSmWOe29rJReVUrCqvGkP6HIeo6WaoLCSFyUAyPlBVy0WzPoVxmTG+fvocyVNErG
X-Received: by 2002:a05:600c:3547:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bbeb8bbfd7mr109832635e9.20.1796505588242;
        Sat, 05 Dec 2026 13:19:48 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm13423061f8f.3.2026.12.05.13.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:47 -0800 (PST)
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
Subject: [PATCH bpf 0/2] libbpf: Fix elf_resolve_syms_offsets() for binaries without .symtab
Date: Sun,  6 Dec 2026 00:19:37 +0300
Message-ID: <20261205211943.859833-1-mehmetozkal12@gmail.com>
X-Mailer: git-send-email 2.43.0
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

bpf_program__attach_uprobe_multi() with a list of symbols fails with
-ENOENT on binaries that have no .symtab, even when every symbol is in
.dynsym: elf_resolve_syms_offsets() keeps the -ENOENT it got for the
missing .symtab. Stripped binaries and most distribution shared
libraries look like this, for example libc.so.6 on Ubuntu 24.04.

Patch 1 fixes it, patch 2 adds a uprobe_multi_test subtest that uses a
stripped copy of liburandom_read.so.

Tested on the bpf tree (base below) in a VM with test_progs -t
uprobe_multi_test: all 20 subtests pass with the series; with patch 1
reverted, the new subtest fails with -ENOENT.

The series was written with the help of Claude Code, an AI coding
assistant. I reviewed the code; the tests above ran in a GitHub Actions
job of mine that builds the bpf tree and boots it with vmtest.

Mehmet Rıfat Özkal (2):
  libbpf: Fix elf_resolve_syms_offsets() for binaries without .symtab
  selftests/bpf: Test elf_resolve_syms_offsets() without .symtab

 tools/lib/bpf/elf.c                           |  5 +++-
 tools/testing/selftests/bpf/Makefile          | 12 +++++++--
 .../bpf/prog_tests/uprobe_multi_test.c        | 25 +++++++++++++++++++
 3 files changed, 39 insertions(+), 3 deletions(-)


base-commit: 12e84ae1e0bd1f221eb804ecfa2a1e2105270015
-- 
2.43.0

