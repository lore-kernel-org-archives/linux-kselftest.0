Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199236;
	b=e0bKRneATsqIv/kLfNdFvyzGaEtviOAraLwOlDo04MUvo9XXrP7ztJRpvho+RmciVyeW
	 zVX/Az2FVag+tQZc8ohCIU+Q/BLb1MHoltLA8tuzeWvvOL5B3DlltpdEVyWrxiXcABESY
	 cuSsU0roeq187LUyz5ul8/l2xy1fBGsdTxxmAkdxYMwviAEnWp2d6tWCW3HW+0mJp6NQ5
	 6sSuyKOzElzmMbaWhWy9q83hTs8/rqFvT8hQ+a1bayb+2lFTkRCz485lxvqMjG77wuMak
	 AfmycyotHTeWAEh1OOV3jDHwCqKcdhmtyQ7tpir9+QS++IpLTvekpbbksSfPxzhhEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
	b=L12a5+I8jcNVV6/5AaDlPorZM3Am+ZskvmPA7bpRgGQhHe6PGE9lQSMvtES63ae5Av1o
	 KLcj3gOocMzc9Iq80P6srwdwb2O8tMgmkdUQLDkKAG+9eHehyd0VHmCXDZNXnJxTthHcR
	 8YpdSZjtXpsxXftoeL7MKoLgEzC7rLAuWF6AbTZEjAHpoEjnWK5JZ14tdbTrHa6FN6zUH
	 6VQ1e/nDFAcp/J9rDGhO4RpynKtu8jSnynquJmC5DNIez+UTFfcR7B1eUcH4+YVaR8JWq
	 xc/GEvZVDKm7vYna+F7v1rrgNjHMVSwN9zhAR5z8m7wudZaDXbqlj/o7pwLJePBXakQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfj5hH0r;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59872606A323
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 08:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59872606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfj5hH0r
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso5825586a12.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 00:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199235; x=1796804035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
        b=wfj5hH0rICcLV81Pu51at03kzqEzoHPBvWPpH5dJnOgLT2gB4Y91SFpdJLaTEh5L2P
         zwxW9wLKGb7x443rstIRupJeVlV3aEGztCOc7Y/eSkzgZCL+IAnTeXroeV2rTmcYT9gw
         3Wie8qTidPnBlAdD7lWgjXYoNjc8+YkG3WW5wGRVL9cPIaR3XXWj/JmoGRPpxdsKyBvT
         8HBgxjN4k7bCDRtJFNsxURP45whGyeKoCbK6oNbACVgWZ/I9V3DbUkyOO4fGZfgSQoGE
         qePOEBr10LM+GCAnB8bg/SPwGDRlhe1RWGgaFkYHAWSodZd4VH4s+9l6PHuO3pnSzmhK
         mKOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199235; x=1796804035;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/bUXWF/Eq9CiLDv4ZoWik36VIHsWYJNVsaEA5xG2PmI=;
        b=u1Do6ISz/VOA9pgMNXXTLjt6g9Dni+SugWboHQXlwEsQtpIiviRekz29cTGLiz/cVw
         gCS9lUbsDui00VnBXhE1usv+6Uzp9NWlzJ6iKNfbWNJImR49/IfP/+Nt98FX2jz6GlF6
         8CVYzpYFb8oNj38hyxCs/NTpUIQQzlI44MDXjBO/vuj0NEFc+epfcdXH4afSILnOafKg
         NGcPb+e/ORSVm/e3Ur9Zti7RjFhkN1UnUScVc39h073UlpVPs93OeAPiaBlvrZJF7vpT
         6H/XMn5LszKEI1q6e0vIMV8TbfO+fadTYECgBOXDZh6vNyHRZOioiFG0ZxjAMlRji2jT
         zmmg==
X-Forwarded-Encrypted: i=1; AL+hErF8aeBthUAv00WfpcQo8kS11h3XDUOXeChsDbiXMDEdyxVMW/brCq3e7ro3rsdxjONWtc1Al0/SGBQu1x8WTkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iChrqDP26vz7FfEdptwo2KeRfzbTSyIyaHEwgw34529druuuW
	JQB8W7fb2/Uzr+Kc5fK8H0isleWCbDfxeb/Aee70YZ6gAh3l6E/Z3UJz
X-Gm-Gg: AZFdTZdW5I9gBzFeVq7HaiEq+cy2bBSetHL3955U5nrtuq58VDBzfIF3qUpxEDEGCXv
	BF48L8Nf0Z1B9L9HC2iHGlnMcGZoflnsJYIyEK0LD69z0nTcq5SFeT0RwjWuNWFMnBaum8oy5Gk
	kiWv4dKGCSHUcDT4Vc03Mr6yQM5PJUtiv9MaOwBSuAQExaOz+l0mKRzepRMffgrEzquwXA25WWX
	28oOF5f/zUCSQlNlilAozcnVE3MPlTjtlJDEuUn5K/SO3l0JfeURMB0DAdKVmmwchXBCmaznsEG
	nvfOUysd6PvYAj2XiBdX7MoaLzaD8Ech5EywB5CzjHOFacV2C+AzsJnh/6+3TfYhPoTppnTG/ld
	M7Piwiq+TyCWjK9s8v1ng7NL3N86JoV6hsNx3Tn+imbnCzTT8yHjb4M01GNckUd5tS76Xv/ssne
	xNUhaDvUH1PDQ+v0owHqV7cnKXkqpueH2GAJIbLLOvsILF8vDPI7TXcfm3sbaB/rkNm2J7x2g6U
	xI417e2YDZAj5IvmthjLhAPeRST2ZAqVBGDoRTgnm+DzoP1jOKKUxGhyBxFkk518g3UUgCPUsX4
	8eJcE/ylTvae0RbSsuz6i0jOqhzUEbtd7tz1ON8lxJsCHh2HdnCac/qvKMUlK10hJ66OwMZp4KX
	EBbdIgv4LO7w/Lhw6O1SIaPQ5im3AIkBTmJoMc/50m5FZCijoxtbZQa58yu+SHxLYuY20yIuEU1
	qNELIU0aqTnmneCwUx1sbhE2E5vMoHJ4Xz3wc=
X-Received: by 2002:a17:90b:2416:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b4c66ce8f8mr20376204a91.50.1796199235330;
        Wed, 02 Dec 2026 00:13:55 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29956405a91.11.2026.12.02.00.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:13:54 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH 0/2] seccomp: document and test Seccomp_filters in /proc/PID/status
Date: Wed,  2 Dec 2026 08:13:41 +0000
Message-ID: <20261202081343.9325-1-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Since v5.9, /proc/PID/status has reported the number of seccomp filters
attached to a task in a Seccomp_filters line. The field is missing from
Documentation/filesystems/proc.rst, and the seccomp selftests never
read /proc/PID/status, so neither the mode nor the filter count shown
there is tested.

Patch 1 documents the field. Patch 2 adds selftests covering the filter
count as filters are attached, its inheritance across fork(), and its
propagation to sibling threads with SECCOMP_FILTER_FLAG_TSYNC.

Kees, if it is convenient for you to take both through the seccomp
tree, that keeps them together; otherwise patch 1 can go through the
documentation tree on its own.

Testing: the new tests pass on a 6.12 kernel both from a process with no
seccomp filter and from inside a container whose runtime already applies
one, which is why the counts are checked against a baseline. I also
changed each expected value to a wrong one to confirm that every test
fails as it should. proc.rst parses with no new docutils warnings.

Gabriel Changamire (2):
  docs: proc: document Seccomp_filters in /proc/PID/status
  selftests/seccomp: test filter reporting in /proc/PID/status

 Documentation/filesystems/proc.rst            |   2 +
 tools/testing/selftests/seccomp/seccomp_bpf.c | 178 ++++++++++++++++++
 2 files changed, 180 insertions(+)

-- 
2.47.3

