Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836856;
	b=aMMqT9yAbTZbDszFwP90c7r2dvrGA/OsxKMv1H65+KjfkYCjxZZWP5jOxCwE9Ug2JpGE
	 MBHAkGyN8U1VwT9mCP2AiwOlZkwf4sm7+3G1IjjxoxuUZ07x6KwqWUpzecY18bs2uBjw1
	 VJSjYzZ7VKc0+EWWw7aElfjzk3BGglN/H/MdK+5EoBJt6rzYdKGk2SNfdqzwwIw2dhCTk
	 /dDDCdThW0zeh3NTUqnabGfUPZkGDgW0yojKc9JNrDj7ns4k4ecZHQFdT612+x2a+r+uI
	 sNtQXkWvQ2FODNfajbYS+u4wH3JRVjem7iD13cwdNDdcgFr8JJva5H0IesOO3zUgUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
	b=M3ZLPy+3c0Mr7C+CGuIvYIZ9N48bTmQxeFwCT9ehNCx2qGuckCRr7qi+F3s+D/IILyY7
	 +Clc1OSHq8vpsLfLAWyFJ2g9HrjR5SYPRiYqp32t7xs1F1CR06xR1z9QXTpOsqebM8s18
	 Rvp7h+g83ccTu3q5CJ2CKPmqY3KCMdoHpisVrMTmPKzROzq0H8ywhDnn+Ag6kPlipjsvm
	 t582yOO9q9J9LuF7mfkSmBld/jIKp06YQx1CBFTeK5NYmZuNbqiCTOiPoer54rYYDb60Z
	 4WRlOFGeYppALcF4zeNXh6ntewDT6AylhZFnnsLjvuJXBPIXQOkdApQqE3tK+eiZc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olDv4G43;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1AF606A338
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 17:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1AF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olDv4G43
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso264778eec.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 09:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836854; x=1797441654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
        b=olDv4G43ouTilCA+O9vVuq7eASvXqAmK9DkbTEKCkqywhkvnAFBFE+/ibWxVsG5Cws
         idlyAMQgfr/iKswVxP8jMVyzE0TEvjmIDm0mANQgwr575irSoalA6+1VJ+bo49GPSD+i
         YBZNxw1pCqDNmZUB0Tri6Q4Rtixml1t6C+0IsvzntuYSM4OR7ZN1Ct39c9AmioShUrH0
         9dWFD+e8Yvj+rdc6Pg+HU+IYljA/fZwI4fAXsKkWSse8ryQ8j0o1t1ScKA3R3zv3Q/Rk
         UNMPgT0+W3RfDd3C/A1RQaOBwcbQxUIWSivv4qvQIJ/4M1KDDOA5dmmqutMvWJldyWCj
         EyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836854; x=1797441654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
        b=WS+L/vLs37BPPujy4hbgdNEnl0rT48CXZbc/ooxp6Hx7GTMfaHHWisEgpoJTd0gFeX
         WCmeM1ZYxVPWGS1QySeGue2pLTcobusI/wEGX17w1OiTJq+6uikiKPzs06CaSUk7/UYw
         07GY4yabzVvoTpCEygc4FZyE3ECLnEKc9TVAOUcUuiH6g41DLglxXAs1hBg36ORIyKhp
         n0XNRWvKEuKIeNIc4toyfxs6WDjZsp9tnEuVzsBbtGh1/qY9TvJPJfEtZMh1TW/sgv20
         9RrSxtggzkzpnFNwL22OQ/KU4oyuZePD5WPL9shbVbDgOV5OZ+KQozCTKR34QH3ETUWT
         StSg==
X-Forwarded-Encrypted: i=1; AL+hErF/Osfs3n4GTIMOn3NeCX05KuUjU6kyCo03rnbECfCaFTTDCs691k3d3eTcSxxhNZt0Fp71/qWTk2ewYAA7Jgk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVcoai9LwpWXLG/H9WdwZ9ED5Be8u/VDIJAlXXHOA5SZ0DpMKA
	bQ+DVs3O8N0uzv+DF4Tok1uTzyoqI22hNHsuZz/add1COTa9ZrmD5YTi
X-Gm-Gg: AZFdTZcGpUZxkpQ1pliUJ4UcoZHYLcvWG7aJ0CC6xcFFuoWvin22+1PPZUZTyDGd968
	CgjLCuEu8C9qu7Lu1JiGUhfpuRm3nMkHq3L8AXT097/SghxsEpUWv8c7AqIy/5Jdq+Y9lX6s5jF
	VinzLftrmn4kCgqxhbaledqvTfSQgmWcADNbK1WmP1+VRqPZX49IqdpUrMPmcOmUVrJdJYhGEII
	nlq/d20r41SCx7wmIJy6iMM3YM8WathJaDFwDg2PuVgR54PX838yANlQiqW8WjgPjKclZSe3DOs
	ibrMj48YHffqWoerDZcByhXvjQBi7Fgc9AcSW9NmBdvlDuUlL4/F0RovmyaylnEXAviYL53Bz5s
	RMzPpjK+Uybuicr0sD67igS3rST0i6lsgREJ1tWEYMbVOQwrauBRp4TtPmyW9N/Z6UwYFoQrKx3
	OdSmsX/YgKNBoTmSZqH8LbsjZ8ccuei41POK0NI2HhE5rLU7xKSpmZ9bf+hXKKYT9hU86XsfKOg
	vS5llHbYFb1G0GMVtmD9Ybf/9siANI0L17RuwxfVYD+tdgFTpM1dYDW5aZDr5hJv7KpLaUldtwN
	iRs7nREc5ED1SE6vG+5cv+Tw/g==
X-Received: by 2002:a05:7301:1446:b0:387:481e:77c3 with SMTP id 5a478bee46e88-389bc373b67mr3138383eec.23.1796836854387;
        Wed, 09 Dec 2026 09:20:54 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:43::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm9638755eec.25.2026.12.09.09.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:54 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	bjorn@kernel.org,
	sdf@fomichev.me,
	maciej.fijalkowski@intel.com,
	willemb@google.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 3/4] selftests: drv-net: add a kperf stream test
Date: Wed,  9 Dec 2026 09:20:44 -0800
Message-ID: <20261209172046.715934-4-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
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

From: Stanislav Fomichev <sdf@fomichev.me>

Add stream.py, which measures the throughput of one TCP connection with
kperf, with the same settings as devmem.py otherwise: once over copying
sockets, and once with MSG_ZEROCOPY on the sender and
TCP_ZEROCOPY_RECEIVE on the receiver. kperf pins the application a few
CPUs away from the interrupts of the flow, so that the CPUs of a run do
not depend on the scheduler. One connection is bound by the CPU rather
than the line rate, so that the throughput follows changes to the cost
of the stack and the driver.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 +
 .../selftests/drivers/net/perf/stream.py      | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index 91feb0d62a7b..b3f9dcac700b 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -4,6 +4,7 @@ TEST_PROGS := \
 	devmem.py \
 	iperf.py \
 	rr.py \
+	stream.py \
 # end of TEST_PROGS
 
 TEST_INCLUDES := \
diff --git a/tools/testing/selftests/drivers/net/perf/stream.py b/tools/testing/selftests/drivers/net/perf/stream.py
new file mode 100755
index 000000000000..14afb2667fcc
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/perf/stream.py
@@ -0,0 +1,40 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""Measure TCP stream throughput with kperf."""
+
+from lib.py import KperfRunner, KsftNamedVariant, NetDrvEpEnv, ksft_exit
+from lib.py import ksft_metric, ksft_run, ksft_variants
+
+
+@ksft_variants([
+    KsftNamedVariant("copy", []),
+    KsftNamedVariant("zerocopy", ["--msg-zerocopy", "--zerocopy-rx"]),
+])
+def tcp(cfg, mode_args) -> None:
+    """Measure the throughput of one TCP connection."""
+    stream_args = [
+        "--time", "15",
+        "--num-connections", "1",
+        "--read-size", str(64 << 20),
+        "--write-size", str(64 << 20),
+        "--pin-off", "4",
+        "--validate", "no",
+        *mode_args,
+    ]
+
+    with KperfRunner(cfg) as runner:
+        result = runner.run(stream_args)
+
+    ksft_metric("throughput", result.target_throughput, goal="higher")
+
+
+def main() -> None:
+    """Run the stream performance test."""
+    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        ksft_run([tcp], args=(cfg,))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
-- 
2.53.1-Meta

