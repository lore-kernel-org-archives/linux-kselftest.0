Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639071;
	b=qsUuoKp2Va0g63IeLCcbpny9BccVJYED+62cqualnNopicPUWnCdyMLcsUJeIdTjC7gb
	 h7u5b0/jOpaYLMU/6oznM3tQnVzpLEuWgXlWRsK5iKo8MRWj2Ki672CxVN0UlgwPqST8Q
	 UVq9nzqSk++VMsvzxESP0NfrZKubprmrCDWRVVdrEQ7Uc9i5IZQuskD2gWpUnqi8HhszG
	 TLVGy8T8I9urmS+/zl6tFcXsO451BOylWY3elJPT1mbW0NwjSX3CAFQv2wt7xIV/UtHLf
	 gbwDZ/wyppPg+oGol/ezWlXcajV07mUPiiQYAfwBHASgYVtsOe3actICfdlDIn4urtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WKgxeLg+6oh/v0s4iXFWkPKL3tqflMGRsQi47SAUqRU=;
	b=mseKG3omcSCJZItRjxyS55Mx/JymLfhNUO2cmmW1RrpJSlHEgbdEFeoKDjpVTRbMoHLS
	 ILbOCprlGJWaykeiIWb/KoUoK1JXNHE1NgjERQ0MP+xKhwbkXQSK5+xvOx6avltsgfolp
	 nnge6IoFz00Fl3g5BAe8MFUHuX/SzXZZVk06Omso/iMhIM7IW0LfkoytGfnyf42+MzDOJ
	 woT6jp3ijJIZqLi1YbSLw2rQllYcQLJod4oR+8bgjm9Y5tGNhROjEHIkkigigX5dw85Yi
	 YDZvaaHw8oPOXgxYJRtiPhvGAPZVEY2UChG4FNA3rgIZLFTUx/Rrp8BYbdk4zjy4Qug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=imHd3ag3;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2026B606A335
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2026B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=imHd3ag3
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-7324cbf47c8so3479634eaf.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 05:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639070; x=1799243870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKgxeLg+6oh/v0s4iXFWkPKL3tqflMGRsQi47SAUqRU=;
        b=imHd3ag3t2DPDqTaA2Q6GQgw4prrcpzq4Qpzc4jvrtpHDT7oLZ/mv+ErqzvlmL2v9W
         SAudFxQvSzELmxSfSHHwjtEk2Nunim469LKpCVM9LW9Yrq1GHgGah99Lm0sBmo9Bx/vo
         1cHTWfIB9zdiP4/xBLW/qCqUs/fwDfAMhz7WqInaoypveRgBNUn6PH6cWHvEKNxr0ymM
         qI0RRVFKntYTmvfaR7z5hHNvg1NzA2W9qHZ58/+tBM5O4jqMm/8KyMSXE2iUHZVsQ+8J
         Onl8rfNPZYIO7UdI3rI4p1sWELV4T+4NzeYMt+vCojwALc3+8wm2D6ig+it5tsiTaqhX
         ZOUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639070; x=1799243870;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKgxeLg+6oh/v0s4iXFWkPKL3tqflMGRsQi47SAUqRU=;
        b=KvndkFoA7dEvjXRJJXAvHMW0VBCckNh6bRgvLzCtPqQ7H6AWJOo0e79pJUryVuNmVB
         /rW/B8JGlGQQt2gIsFbkjVLmCz1SAE66he81qRqMUdYtawsx/RXkQXATdVRfPLCRYDHb
         JVoSKAOXaxT3Y2v8huMtTA0qP6pNd4vVaz1LlJl4DBo/Bk+Fjghkk98EQ2U2KvrmRDaB
         U2svCd0F+ypC3iQUcaEP109aDuQCy+Kz+UyBOTzrfj7UeVMlNCNS3y+yx2IwwyPN9/w7
         mzuh7vqn2MPdr/4bOEqJAGxFj2Tuhi2UKvB+Zl5msLXPQZOf9GQ3h0D31WmO8BBOTqwy
         /8ig==
X-Forwarded-Encrypted: i=1; AL+hErF+EhcX3nH2ebQ/4U33fxIGL9zTe20RaNjj+JLvLs2P3X4VtLfPk7oiPD1ROp/LQT8QM2QM3pNYLvxiIPwV74A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxIdaXIf0c3/3QLIUV4OXyuUBoXwHRw4g8761VxRsOs3UANSC0
	AhXu4ZypF0AO/5TtwRwEujoWxmQ9GKIzoNofLefsXSNY6DpaTTCCmZN8
X-Gm-Gg: AZFdTZeEE88l8dP36zD/IfWq9D1rdZwZ+dacgCvpWE56LQjZvLdp9+b6LHbJMMEELzy
	sPlVS2UQM+3cODf8NjsUkXCT0DcxuuPgPzat5oT0lsI6nJ3tE6UwOJ9ZH1eEjjeEAKQh8BxmH22
	jxqXZtwlQaP097l76r9nuZMrviiceNhWrVQEhtCrp06Re7k2szLabXLC6TjitI+caORMuVRzlIV
	uolmah5JnEd2Q78wjvFxzwCNBmPw6VitY/QGD1nf+O4QMuFjLMyN+5olJ134OnS2pYBshRA6yGj
	yvEqsXhUFvqxkWz4kHb/6G7wS/S5aAoa5N+/uNBHeKjGcJi6ahtijtnY+oSkFneHWubuTBw7+5h
	rmW+Per44nUHLZ3A8PNPo95kZ1psYjU8OsW15gbl36qi/K4kC8Q1bGJSuH7l00VUNgtTa2w2fof
	YJ7JjwiJEXIgW+89+VIwGTiabu67v3kEQkQfa6VnKRD1OTqUmJ5teO8ps8RONTY998LJDcXMrZz
	nSunz3GcSOLDTN6f1L3V52xx4thULCuEC6aUi7pZRnRr47LxvQ61LNwQHcMDklccfHV/vgRZaRt
	ghsvzBMu8zJe5zk9CXR/B0Qaf9boFLVYZ3DPANwfDvqyL1bW9jG8Hib+uHygbiuvJp13yaXPi2O
	YpArK5ZrSwhJ+FS/08Q==
X-Received: by 2002:a05:6820:859c:10b0:715:21d1:b70 with SMTP id 006d021491bc7-73abd9e1060mr14931789eaf.4.1798639070100;
        Wed, 30 Dec 2026 05:57:50 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:49 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 0/5] tools/nolibc: fix strtol() and sscanf() when there is no number
Date: Wed, 30 Dec 2026 07:57:42 -0600
Message-ID: <20261230135747.406694-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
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

If there is no number to convert, strtol() sets endptr wrong, and sscanf()
still counts the conversion and stores a 0.

v2:
- New patch 1 with more tests for octal numbers.
- New patch 2: return directly if the base is invalid, and reject base 1.
- Skip strtol_no_digits on musl, which sets EINVAL there.
- Skip whitespace in sscanf() in a separate patch, with a test (patch 4).
- Drop the uintptr_t cast. It was only needed because I used uval for the
  pointer.
- Fewer sscanf() tests.

v1: https://lore.kernel.org/all/20261224072826.255416-1-danishkhateeb03@gmail.com/

Thomas: your pending overflow fix still merges cleanly with this, but the
SET_ERRNO() rename has a small conflict in stdlib.h.

Tested with nolibc-test under qemu-user on x86_64, i386, arm64, arm, ppc64,
s390x, riscv32, riscv64, sparc64 and m68k with GCC, and on x86_64 and arm64
with clang. Each patch also passes on its own on x86_64 and i386. The new
tests pass with glibc and musl.

Danish Khateeb (5):
  selftests/nolibc: add more tests for octal numbers in strtol()
  tools/nolibc: reject base 1 in strtol()
  tools/nolibc: fix strtol() endptr when there are no digits
  tools/nolibc: skip whitespace before %% in sscanf()
  tools/nolibc: fix sscanf() when the input doesn't match

 tools/include/nolibc/stdio.h                 | 21 +++++++++++++----
 tools/include/nolibc/stdlib.h                | 12 ++++++----
 tools/testing/selftests/nolibc/nolibc-test.c | 24 ++++++++++++++++++--
 3 files changed, 46 insertions(+), 11 deletions(-)


base-commit: 7f77437e795bbaed6de60fa8b8bf1290eefaa5c9
-- 
2.56.1

