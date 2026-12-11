Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980760;
	b=KMdlMxom1z61eepKU0UugwLGpZS1/f+ftPcTT8WcfgvYS7gtONkgTjlvjVJztteDeSJ+
	 4AICiavUrJ8GCsvjI225U6keUR0oWzDQkAdGWvTcfhCpyGwEECQC/63Vi74ecb71sTPaY
	 I0Mn+9H/gmNnksukqi1d3PJfFNIxqBS8gMIYfuwZo2E8IkSJiuKSt3DqNiogXn0/i50k6
	 Xle+CxwfGxzIIcXwmybTy5sptFEGpKPKD9skYbynrAv4NJZy8qmyK5wmEyPZBcA6x55CJ
	 4qLpwyYMk+ZpDAirRikGvBVWtwPo7vR4lzekV3bvwti8kShLVenvCbV6QCr7vD2LyGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eOLmWpen/6OMKJPh7tNnKxtszHY9Fn4h8gwBkRmTytM=;
	b=KkmL7AD2NyVHLbFwzFp/O0mJXbkcHtMsVMXrSDFeeZOGTmx1CM1SIwLO7EV6C0QevwLb
	 3g4pGZ7n+3J4DIbBuFFwjuuXV1fP+3hlMTjZbHfAso7kPlGwnpjwkOD3AT/zohliTrbqB
	 59Kcu7LBkjdxMb8KGMnyZZ8gwpj0GQsqDZr3TcBJyfgPT3aSWL6bHRCzo4RwlyPatWvY6
	 KzgdQvJq8BK+5doOH/keKiv+nulLPXcvn09B0UAqelZHdLUYC72bU6ULvf3oHkMD3YNTf
	 jctkZQWtYiPU1wrx7bVU74GxKazeW/C5g4MWRuFR3ED4zYg1jArDpKbHv9aFkiBlRSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKk+uiHI;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2BC606A6A5
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 09:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2BC606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKk+uiHI
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so111791666b.0
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980759; x=1797585559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOLmWpen/6OMKJPh7tNnKxtszHY9Fn4h8gwBkRmTytM=;
        b=fKk+uiHIWslst3xqJttPraKcKRx2FQ6P9yrF0L41B7kl0F66fiUNne5K/WxxwF0w/s
         Znk5lIFPlznrNza/Fj9Sgu4DTFaAs5FtWyTL6eLE3/UnyYeFEM4DUeYf1rSUS2abquvD
         fy3oXNmxTM4Dgg2/bqM+LXvddB+uEeUA17XNLRlk4rwO9AHn9JfgKcVXAHCUflRpJ/kO
         y3Ww3uE9RZsXElz/+/uxJW5KQ0sXIAS40FcaWBRSob9pE62VzyA3CuPnYXb0AZddZ/pd
         OJzIZ7+8x9Ihrgq4k4Gq4W79vqhOPt69oALc2szH/4miJsBbKjG82dXrm43gAPumtzHk
         4j5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980759; x=1797585559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eOLmWpen/6OMKJPh7tNnKxtszHY9Fn4h8gwBkRmTytM=;
        b=q/fSM5ihWXg9/kXGisLMoSBx1XFT6TNzxVr9bkmw0O76GaFQFIqHTzkG+jMcg0IpIA
         SqHuy4hxLGHqOOY+tG9Up02te0nuQaANVOx8u1LEIFCbKKokdi+xxT7hE0ZjJpfNQWi6
         9li1jn4cSA5cgC+uoyvqS7tibnSnsDYpA3ARMaEOal2e73j+otmRg55+d9AoUGAf06x1
         o1+wNJstiiE7o+0OVSDjd729/GfxJOXCFlcCfdkhfAeb6BEBaTajEnrhgBwIUIMDCCLS
         0rrV4leFHgY3N6WJet7cgPoTUE6+2KNz0QpCR89eBvzYpSCih4jL7g7+R09xdq0mdf7H
         DsLQ==
X-Forwarded-Encrypted: i=1; AL+hErHNpmq3YwJ4k6foYUmP+uK6sckNcMWQ2fMBxDTfYjLwhch7QxSYbigvOLPnzHoKBM+2yqj/xvPl7KJWhLdaHwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlCMgzE4j5Y9y62j/LWXHBshafV5LLBxh06lOwSdiXPULxEMf5
	1EWwLgeMm0wFYJVlPNJkuDt+3EjOIjIKrClIWjZrPS9SPtPgULSasEyx
X-Gm-Gg: AZFdTZd4+g1I0awwyBCiod1ocVhKfkSOjbKT1fF6e2dfJSmYeVuZw8Q/+kRZFgOjYqO
	pAwhHON6lfN/zKcIIx1mrJoSKzOc2RuwHoV8nSjp2FhsRAHnsSZx3Zzkh6IF/hiT87F8UEB2Sdd
	2CWh8sZul7g/emmc51TFLsvfuUEwIh0S5PXtASSftGO82jUUP3DBkF/OhPdKUld7Baze+Bo3ny8
	zsWIu+M6sAoOmpZvDAkDyaXhnQOmBmYQ/3Ccih3ePDNuvqX7rkrPYsrF901fCGUu3tmf/hBQt4w
	mM0muywdKyxmY9XNB5DdPdwtBvfYSwYN3iDi+WXlb46OlMrKy3Mvl0JSlF4+Vms3BbeAAvcgJ9b
	i46yeu9hkU2ZbjAtJMCev4+on7B7p3JToktDp1Mu6hBHQKYlYF9xIyl2xYUJxHro0CT7nucPvOZ
	HFvgnMOBh3CdqaFGeYWVfaAvrFIGLrR7AVtTHWIcpF90dRzjlPxBQNmvxpDxtQ3IQvwKi6CGRdn
	VFfWMKJyfJbBiBoFrdL3hOa5W8pZBT7SKJSKDevfJp8jg49V4piPQCIAwIkTkRjWUBQcw+H8CfN
	o2S7vYTgDIBZD7MmSwb0hJ8T4NQgjP19otbwt4IQhhrJSOy5
X-Received: by 2002:a17:907:1609:b0:c55:8fff:b92b with SMTP id a640c23a62f3a-c55d1170919mr148339066b.37.1796980758602;
        Fri, 11 Dec 2026 01:19:18 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:18 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 3/3] wireguard: selftests: remove a peer under load
Date: Fri, 11 Dec 2026 11:19:14 +0200
Message-ID: <20261211091914.20358-4-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091914.20358-1-apasichnik9@gmail.com>
References: <20261211091914.20358-1-apasichnik9@gmail.com>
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

Remove a peer while a UDP flood keeps its receive queue busy, re-add it,
and repeat ten times. Packets left on the per-peer receive queue keep
the peer and its keypair alive, which the created/destroyed object check
at the end of netns.sh reports as "merely created".

The ping after the re-add makes the new peer handshake at once. Without
it the other side keeps using the old keypair until its own timers start
a handshake, nothing flows in the meantime, and only the first removal
happens under load.

netns.sh sets message_cost to 0, so every removal under load logs up to
1024 "Packet has unallowed src IP" lines, one per queued packet. Ten of
them overflow the 256 KB kernel log buffer; the object check then reads
an incomplete log, reports peers as "merely destroyed" and can miss real
leaks. In the worst case the loop logs about 1 MB, so raise
CONFIG_LOG_BUF_SHIFT to 21.

The loop adds about 13 seconds to a run. Without the previous patch it
fails in every run with NR_CPUS=1. With the default four CPUs the leak
is hit much less often, so NR_CPUS=1 is the configuration that checks
for it; the comment above the loop says so.

Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 tools/testing/selftests/wireguard/netns.sh       | 16 ++++++++++++++++
 .../selftests/wireguard/qemu/kernel.config       |  2 +-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/wireguard/netns.sh b/tools/testing/selftests/wireguard/netns.sh
index a8f550aec..78b7c421d 100755
--- a/tools/testing/selftests/wireguard/netns.sh
+++ b/tools/testing/selftests/wireguard/netns.sh
@@ -207,6 +207,22 @@ n0 iptables -F INPUT
 ip1 link set wg0 mtu $orig_mtu
 ip2 link set wg0 mtu $orig_mtu
 
+# Remove a peer while a UDP flood keeps its receive queue busy, then re-add it;
+# packets left on the per-peer receive queue would keep it from being destroyed,
+# which the created/destroyed check at the end catches. The leak needs more
+# than one NAPI budget of packets still queued at the removal, which is only
+# reliably the case with one CPU: run with NR_CPUS=1 to check for it.
+for ((i = 0; i < 10; ++i)); do
+	n1 iperf3 -s -1 -B 192.168.241.1 &
+	pids=( $! ); waitiperf $netns1 $!
+	n2 iperf3 -Z -t 2 -b 0 -u -l 64 -P 4 -c 192.168.241.1 >/dev/null 2>&1 &
+	pids+=( $! ); sleep 1
+	n1 wg set wg0 peer "$pub2" remove
+	kill "${pids[@]}" 2>/dev/null || true; wait "${pids[@]}" || true
+	n1 wg set wg0 peer "$pub2" preshared-key <(echo "$psk") allowed-ips 192.168.241.2/32,fd00::2/128 endpoint 127.0.0.1:2
+	n1 ping -c 1 -W 1 192.168.241.2
+done
+
 # Test using IPv4 that roaming works
 ip0 -4 addr del 127.0.0.1/8 dev lo
 ip0 -4 addr add 127.212.121.99/8 dev lo
diff --git a/tools/testing/selftests/wireguard/qemu/kernel.config b/tools/testing/selftests/wireguard/qemu/kernel.config
index 368fd9d60..1adf7cb6e 100644
--- a/tools/testing/selftests/wireguard/qemu/kernel.config
+++ b/tools/testing/selftests/wireguard/qemu/kernel.config
@@ -67,7 +67,7 @@ CONFIG_SYSCTL=y
 CONFIG_SYSFS=y
 CONFIG_TMPFS=y
 CONFIG_CONSOLE_LOGLEVEL_DEFAULT=15
-CONFIG_LOG_BUF_SHIFT=18
+CONFIG_LOG_BUF_SHIFT=21
 CONFIG_PRINTK_TIME=y
 CONFIG_BLK_DEV_INITRD=y
 CONFIG_LEGACY_VSYSCALL_NONE=y
-- 
2.43.0

