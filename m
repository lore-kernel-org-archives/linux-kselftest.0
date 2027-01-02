Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851940;
	b=jyI9apFIxdjbd+2+EaLd571FnthmmNA5CQ9V5RQEiis5aY4IJm4oxPu8dess0LwE50Pi
	 p3uqjKuIB4qfBeoNcgEs2SXAErIrgFBsQq1kUj9vUUoC+H1jMLDcAMwGKgNNPa+0+h12P
	 x+d1tcaqNWMmesuL2MO7CNSNidR47gZBtby0bRbeq5mdb9/1uLpqasKqIEdcx8CZzgNKV
	 Vl+OBV3hs1iw0bFfirEjZSEtWcBHE0FrDWQhRrrPQQubJlgPq2PAHain/nA1vh/8LVe8Y
	 ZiAxuMkGZSwxx4H7MKeYo3ZZUPyBUG5zGI3H2cMkgblZfhm3K08nTx9zLXf4J5403fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
	b=0jk04tNNy+CC8Mi8aygHwIoywlHYL83Z8b2AwQpX6Twp+hmg/2pO6eXRsGctS5+hUyd5
	 Y4c9cdWv2NfB9N8aZmrsiJLuD+xdsadmBi26qBrVyEAfH/mHjnjrtejohMrUVsCqI7e2r
	 LrPhTBhHrov1Ba2EUAFfJ9A7ZCwh2ByTH/YVn7XI78jc8lsiWkhvblVxiyiwy4W/w+jLR
	 Ak7azqZMZmhtsWHRGPU5/hN2ChM/qq8CiCWLEHWCBUPxZuoNteSxNQAQ1wWC1cIzjeGoA
	 yoCGDLVGzWZya9D6snS4qCVBsx6peXPpvcvWB9IHCQ+RM4CwbKYQc1qhK2Tl/oN1KCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVYtwewM;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12E6606A31F
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 01:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVYtwewM
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b6202bd026so2909775c88.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 17:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798851939; x=1799456739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
        b=hVYtwewM1LX9AGh5XXr7ZH60qiY0ahvKbntGtnQiv9IJYMzTwkTFWExNyWb2QQcfRb
         CBba07qxEVmn/nWlacgWPHlJ2hXyEaszzEfH/3cjksWChIW5G4SWUiMBnktSXxSm0X/3
         hZqxuxsuwJkgIhduwN6i05x/YyYfI+n4Na4010vDnYKjLsPNjRpHaTgGZJHMB4zFHRyi
         hZNEAiwfDRFZ5xTpvuHEtUhQ14jYJ0JyXANMO3A+w8liG5RHlwXLqihGryc5vSn8NyhU
         3dBrFu8sydKN5wzd5Tuak8t0KtitxF7D0tGGvpZlXHQ2GODovwdbDsxX1RUGgKjvnFW9
         ojPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798851939; x=1799456739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
        b=pYKYlKN6crF41UBD1bhS9fVZMIPWC+3CEw1+gxFH9jJcH6yqy/sGEb038WiJGdRH9I
         K0kz4R8UAPq6NIAcJV1cL8axbPIYy75DISUwvkBpH4XNjTzcT1XnWQgByA1oqQNhCxL/
         q62BvimbVDNswDOM/e2sCTYyHmZQWEae1KK4f9uTI5oBMlz8Aijwauw+iQn2l45jigNS
         XJJPMgJ1jrkLwtTV5hBR62mc3Dv7gKVBR65jzR3Q0JcAH/5hqXlbswfcYaMowHvKAwCl
         A7mzTA0HmkTMfzp9bRkt1tTbZNnRHIYZWdw6xIsPoC/HqJB8bk+R08qqVnXZTaTqsWcA
         izlQ==
X-Gm-Message-State: AB4q+uEJ5bYB/68vwj3PJXtTw/g7W053nTd8AQ74uDhiprSvCtBX5/T9
	HN4Mwooggm1XXEZhWpAYfo8GxO4hLrlrhhwiD6T+j/wCqhh3/Tko9nUs
X-Gm-Gg: AZFdTZcudfYIxmRhXefb3ReqC8/7mzNDqTFgBQMPeh14XqTw7F9owh2yfwyPpVbecXb
	8fJURfqciYKdxSo0nlCFEIDdxHPp29JVvzWKnsxmU2jZi9ouXVKbEgTuzs9LFuUZQX8pIaMmURh
	eAvp3NL7Z0SsTJ5/mJyT2EMVPiA5xZA17Asi1VljZv4wMqysEeXJ4S7s5gG7hmfYbnvyM/NhmIo
	SdLguYe2KoRp4OAtU23SvDZ/jPNvKn37NuNxdQYg5zPs4GVa2j/JLsGFPgUlCRXSIey5rAsD23Z
	TWkd2EXcVF9u4JbzzmFc7oGJg0l8hOB/k8Tznb0xJPdJRD+Mvg4rFSkeZmLqiPEWKQoKRt1TYtX
	geSk4yVNhlkPJlE+VVom4JZfj4H6t68sR3qYr0GHRauOgbG+hfBPE5rHI+s6rSaK4rBJXotfumw
	g+9qSNVERCqGEqabc8hboQIBrOetcJKyaehh3Di6Swct0tCsXMcoDTb5xmUlkSrG3KTxvz0lGOD
	K68f/nmj/wyzndzANXAhpmnkajaVLFdhXv/wSjY6rlMtuNr0emnTjPIFGihZgisUWtGsvKhQmZ1
	Zqm5bO6gpT0s7Pn0dLrfYZ439Exo6ru7AbtWf7j3rU1qa9IB7fc94pMNJZJT9XHDhLjSuRdjrJT
	TfRnmcEUQB6R4kNQKQ8RruV+VmnyWqT/yOJ2rmQp3fnl7IBcxnUgUmgVtUhFx0NAO3Rrh05M0yY
	FA8Uv4JkrbSpJ86+gtRnWxYvPsvfo6AeSi1/sCU39TAtmBooQIWLcWrw7ZBXeLu5r4XUWrBYc6i
	9cwQBTMliQnUe2LElWARGUqErq4+HtlvUuank/7tpU++SQz9RZsAQQ7CP2V7iKejSGlULWp8t9M
	jZWE+upO/mB7ZB4N+LRJmgRpCg==
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr35213208c88.6.1798851938775;
        Fri, 01 Jan 2027 17:05:38 -0800 (PST)
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm118108199c88.13.2027.01.01.17.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:05:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: shuah@kernel.org,
	skhan@linuxfoundation.org,
	brauner@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/coredump: add settings file with a longer timeout
Date: Fri,  1 Jan 2027 17:05:36 -0800
Message-ID: <20270102010536.3919683-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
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

The coredump selftests have no settings file, so the kselftest runner
stops each of them after its default of 45 seconds. That is plenty on an
idle machine, but coredump_socket_test and coredump_socket_protocol_test
stream the core of a process with 128 threads several times, and are
stopped while they still make progress when CPU time is scarce:

  not ok 1 selftests: coredump: coredump_socket_protocol_test # TIMEOUT 45 seconds

Run times in a 4 CPU x86_64 KVM guest, with busy loops on the host
competing for the same CPUs:

  busy loops per CPU    socket_test    socket_protocol_test
                   0             3s                      8s
                   2             9s                     31s
                   8            28s                    102s
                  16            49s                    181s

All test cases pass when they are given enough time. Raise the timeout
to 300 seconds.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 tools/testing/selftests/coredump/settings | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tools/testing/selftests/coredump/settings

diff --git a/tools/testing/selftests/coredump/settings b/tools/testing/selftests/coredump/settings
new file mode 100644
index 0000000..694d707
--- /dev/null
+++ b/tools/testing/selftests/coredump/settings
@@ -0,0 +1 @@
+timeout=300
