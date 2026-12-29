Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518400;
	b=mRdm3O6gQawwxRlWNkHwXdwrhYjDX6hVQsxRrI9QkBwaatpfLxJgjcgZr0ACnrxNN9kM
	 FYVsDI3Hd6diZ1mHdck4EVRsHMFN2S8a+R2xqVXYHbyT5fgg6khYPPGQQo8BC8I1tEsSZ
	 IRN5IijEZS0NkiC4E7s2CVnTj34w+8cv9ECW+lO7sGbXWLuKv02YQrOKt2iOtDKsblKCX
	 83TwOgGCGDWNtApTtRKlT5P5ymVl6xeulckc37xqvazfMto5O4C62gaIfwbEYg5J5qIry
	 dqAQcXJSw7XJnD51AZsM8jLZqbFfQVJn7R2vTCgjKzhAkRlIGXOTjxGtD9Zq0a4Sbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518400;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xPH20MLhfEf0NL32vp8diikm0aTg8K7TRZ+x4PYe1fs=;
	b=vuCI35t8lvaOR4C1u41DcEI1//uCqfWNgU/Ub8yGdbtBofCAnkSeFGV2HKDohQKx+RHI
	 5z0IlkKaWgZXKFStcBD1y/uo1HeUUqJh2whe/o+XPwl9f2k/5C1E53U8EGA9zE64e1Tlm
	 /GjaLmwn9sNPAk+O4oHVA7Dxe9U7SzylTuoiToA/FGsFP3nkbk83BTHwndQOfV8b/PhrT
	 6W0jPx5gdKH93pU6go7HRvVNWPdONxAlcPQVdTEwQWVf8fKQjYb6v3PZjVnw1sEtgyUDf
	 G4R3DkkHklFF4yZ6VAuQTRyENY2zP7KGtKHaj0Md/XsdylKR2XfhNMIGdhzYPRU27wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b="TfP/UFJU";
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49914606A31F;
	Tue, 29 Dec 2026 04:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49914606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=TfP/UFJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=xPH20MLhfEf0NL32vp8diikm0aTg8K7TRZ+x4PYe1fs=; b=TfP/UFJUATWk
	v+Axesn+XtvSIx1W1oEBFch7+h0SiV9JV9YprxLybi6u1PrFaTwgbEXWasJqscBVNFBKsmWhoBSc7
	NyG5NzUvNig5hPsZ1SbLx+BnREoubIyHU41IYzPDchPkiq4msCYXajFxpTjiokRj3yMxmxJYXCPKs
	BJvj2q4oCBpYk2NeM83FehtNfDsVydEzm1FOx9VUXbc1z0IeiaE0iEFLp6gtbJUBPI0+5pMKUP/P9
	lpXc2gTIfcfqv5OTKo0lSVb07kuymvLkSxxYKjLuh6Ijpax03iibpktNQOdzvUIVHkCfNvepg1mcW
	joNzpOH9MVKOykjtcsBpcQ==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiOml-00FQy5-2m;
	Tue, 29 Dec 2026 05:26:18 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	"Hans J. Schultz" <netdev@kapio-technology.com>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next] selftests: forwarding: Flush neighbours in the locked port MAB test
Date: Tue, 29 Dec 2026 06:25:56 +0200
Message-ID: <20261229042603.4184895-1-eva.kurchatova@virtuozzo.com>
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

locked_port_mab starts with the neighbour entry for 192.0.2.2 that
locked_port_ipv4 left behind, and the locked bridge port then drops
h1's traffic for two pings, long enough for that entry to time out.
The locked ping starts a broadcast resolution, which the port drops as
well. When it fails after the FDB entry is replaced, the next ping has
already queued its first packet and gets "Destination Host
Unreachable", and since ping runs with a deadline, it stops at that
error. The check "Ping did not work after replacing FDB entry" then
fails.

Flush h1's neighbours after replacing the FDB entry, so that the ping
starts a fresh resolution.

Fixes: 4a331d346996 ("selftests: forwarding: Add MAC Authentication Bypass (MAB) test cases")
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/net/forwarding/bridge_locked_port.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/net/forwarding/bridge_locked_port.sh b/tools/testing/selftests/net/forwarding/bridge_locked_port.sh
index c62331b2e006..e0bf223d5f46 100755
--- a/tools/testing/selftests/net/forwarding/bridge_locked_port.sh
+++ b/tools/testing/selftests/net/forwarding/bridge_locked_port.sh
@@ -201,6 +201,7 @@ locked_port_mab()
 	check_err $? "Locked FDB entry not created"
 
 	bridge fdb replace `mac_get $h1` dev $swp1 master static
+	ip neigh flush dev $h1
 
 	ping_do $h1 192.0.2.2
 	check_err $? "Ping did not work after replacing FDB entry"
-- 
2.56.1

