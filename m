Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725831;
	b=vsCecOARyFjuUT6gcBdVTSKhloP5Yt3XHK93nqyZt/d6MWmQnEN+wffh4L7O47W9TZvy
	 8oq5T6B1nfPLwdBnCRS28v2NmySbuIis9TN4Ln1xSvDkrqEjqwlk7XwPahxqX3Ixm9aVT
	 /C1XfiWFFM0jAoJLn6A11If9PHar1yuz7AQiFJ5tIrosxXCR9hsvyJ73Oqw8nK3ama+Uq
	 md88tJcsb7vG3a8A8Aab9+fBQpghv90UO2rH0R+ejoM2dYqh7ahUdPtAD/m6cYOIbskff
	 2ParwezihFKhGxtjC0VdCHLtwumYCA9XZ7EcqM09i4AFYUM9P50WGW3MsYrU/mdbbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oVMjTFeeYTysYxYZiZJco99wdMCMOg6eckjRFily498=;
	b=FDukg6xzhQ5YzdiDtoEPQdpuUw1uXAgWM1PRO2Z5cklE3yKErx7J8QQuWqClkt6qO0HN
	 DC+GY5b1nga9qtsc58wrQ+aY98qEgL7sy5bjS7BrewKm2R2HXsgS9J3wW81v4LlpGs619
	 vmFo4Eb+CIlMlAaBX63/qkX74uotOeTYt5xcnpQz5sKIwQV+8Ki290EE9zIOa1NaATLTW
	 UfAkLJlgK/E1GaaCJBdCsJ/Xbv/JlCknQHgI07ZjUAwvsdlxnIn9sOkduxYPc5pt27rUs
	 O7ts/eGdjeig/yLO6hCaWNv4fJqRrSXoklLygRIw1M6bqvSQO1O46XQvjhGRXuXF++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUPm8lwm;
	arc=none smtp.remote-ip=74.125.227.193
Received: from mail-pi2-f1.google.com (mail-pi2-f1.google.com [74.125.227.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7700B606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 10:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7700B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUPm8lwm
Received: by mail-pi2-f1.google.com with SMTP id 41be03b00d2f7-ce167b4f0c0so90763a12.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 02:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725831; x=1797330631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oVMjTFeeYTysYxYZiZJco99wdMCMOg6eckjRFily498=;
        b=tUPm8lwmVgIwpG+zDp0o8xU2rnxyvirdwReo6gi4000Lj0P7tIcAaWwKa067erRzGy
         tePwGpZ3lsG7HBqNEJaUYoTPK1iKljg+q48PhbGWy97Gd247zc0Ulb4t+AWVwqHdkuTC
         DI3C7/CB9Ll0YQGtuHkkjnDwFunzKzSwdHZtvE4gk/ipRFT/A+wF19NNi/e9g39tmp2z
         MwojLndS11GliInOeQnCHuxIqGeXITd1lxcjWWCnS1ltmyYWpqyZgHKgHHtTUrj5ecMW
         YhhpfrTQKA6b7ROME0gg6rpXUmJJtpscQM6tgtZ5yo1YeuwIojHmiVR1CdYjHPfzakhr
         Pg+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725831; x=1797330631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oVMjTFeeYTysYxYZiZJco99wdMCMOg6eckjRFily498=;
        b=qKIYEi+RW8pNz6j0JD20jqF7kzKxz9uf6ejECqeAlVNkZ7ab2DjGYaCruCCeIlp7T3
         8AhgtnRBd768WZ/FC5oZkvSfuQkDzHyAN6qBzo2Nr8qCRnSfZ7981Kx3GWbTJlNEPL5t
         7SC06PyIAdsFMwKLGERdobaMaowFmy4muGbJ1LMVVTB4gRFDJquimQMG7+0mDeFbddRi
         9ZQvfIFW7Pii7QYe/zTPG86KH5PqGNHfmKmX56dHSMNO8QnP2HvvUH9Kpww8hZZI+Kgz
         42ezzSsW0DPY88R5TbUzitR4OzE1AyVfwFmnNOKVcmwpqC/3EIf6uMXgs63Lv0QiZD0R
         bL8w==
X-Forwarded-Encrypted: i=1; AL+hErEVoBzm6QkZtejqkMeLGb+qCRvzmYMKhvlO7JpokLRsOsXS9C02MDphNaovy7D1Q0AGtKBlC8qBwLywStuqfzc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E7pNeQy/ls7ca2Erbq90Xl/NcXsyX40aS0m6isBl67XwPJVza
	vJa2UJQrNKp/gIHLNnC1IEeYHqNKnDPPKxnJsTbEBpS/0N4RVtdWYEYW
X-Gm-Gg: AZFdTZfsH0EpGDDyq0YIdwdWp+e8Va0s0b0rJ57gyMTz86FTTTlqEEouLzqu7rbj0TJ
	Zl65qS1VVhzM76WQCqLY7mS56c7kimJe//k5kgkaKl56U5Jouy6Hx46e8i9m3PJ3NRDB3KGaISB
	JFmLrHUREg8ri7SihFK1qdEsX5J5nfEYjk9WUz3lzFezvZMzrmdA+g3Jok7XHfXwvd3RSLlCsXX
	7NuFlW0mMKP7iNslN3P6jb+vUzeqZNbUonf8z2Lk5zuac771pvYcrATHFKVCgAo62exabwneFJo
	6031OZMhebpADcmgtPHtTFDeKPh80tm806+8DHTIFHOA10EaI6ib4PHXfpx3obgixdseKOuXKHa
	DAdrFpfWVCRzF4tCPVm9sPZ7HMM4eBAC72KOglaHBDMLi2qNKLSN1XxfJMtdZyNhOb7FaJthzca
	4b3FTdY4uDSVsqD6FmTx9BAkTEajBjVZX7Yd8Ug+RnBeNCIzU/KDiyccb6zhUb+hlH20gDl85OF
	s5d1Mi443czlVlKN1ZtHreeZhlzTh1AaVeJHOJEbacjggdG+ywSbtLZSCRITEUk2Pzf5e9F5ftG
	FSTpKPAHFiVDRt1h5O9s1GPxqmxK9zRbcr3+EqsxAPcqIfX++JJpnMLJFHYMJSknSjXgAKvj2C2
	wuxfpvMtAH0ZanQ0ke0L5KsaNC/rvrqKcD47wHyPG
X-Received: by 2002:a05:6a00:4fc4:b0:8e0:e839:cfc3 with SMTP id d2e1a72fcca58-8e0e839d642mr6814184b3a.53.1796725830509;
        Tue, 08 Dec 2026 02:30:30 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb05d3sm7558733b3a.38.2026.12.08.02.30.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:30:30 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	willemb@google.com
Cc: horms@kernel.org,
	shuah@kernel.org,
	0x7f454c46@gmail.com,
	dsahern@kernel.org,
	rastislav.szabo@isovalent.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH net-next v2] selftests: net: tcp_ao: test listen socket RST to a v4-mapped peer
Date: Tue,  8 Dec 2026 10:30:07 +0000
Message-ID: <20261208103007.26866-1-dennylin0707@gmail.com>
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
Content-Transfer-Encoding: 8bit

Test that a dual-stack listen socket replies with a signed RST to an
IPv4 segment from a peer whose key was added with a v4-mapped address.

Commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4 segments
on IPv6 listeners") fixed the key lookup for this RST, and a selftest
was suggested in its review [1].

The server kills the accepted socket without sending a FIN or a RST, so
the data that the client sends next reaches the listen socket, which
replies with a RST. That RST is signed without the ISNs of the
connection and the client drops it as a bad segment, so the test checks
the OutRsts counter on the server, and on the client the bad segment
counters of the socket and a tcp_ao_mismatch event. The case runs after
the netstat checks, as those expect no bad segments. In the _ipv4 build
the listen socket is an AF_INET6 one bound to :: and the key is added
for the v4-mapped address of the client.

Let __test_listen_socket() take the family from the address, and let
test_cmp_getsockopt_setsockopt() compare a v4-mapped key address with
the AF_INET address that getsockopt() returns for it.

Without the fix, rst_ipv4 fails:

  not ok 15 listen RST: Counter ao.netns_ao_bad was expected to increase 0 => 0
  not ok 16 listen RST: OutRsts counter did not increase: 3 <= 3
  not ok 17 Some trace events were expected, but didn't occur

Link: https://lore.kernel.org/all/CAL4WiiovxhEi8G4W9F7faF9COPTaUcjo_1VF2ObJpbUB0i1ibw@mail.gmail.com/ [1]
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
v2:
 - Check the TCP-AO counters of the client socket instead of the return
   value of test_skpair_client(), which is never zero in this case.
 - Wrap two statements at 80 columns.
v1: https://lore.kernel.org/all/20261205022210.49972-1-dennylin0707@gmail.com/

 tools/testing/selftests/net/tcp_ao/lib/sock.c |  14 ++-
 tools/testing/selftests/net/tcp_ao/rst.c      | 107 +++++++++++++++++-
 2 files changed, 118 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/tcp_ao/lib/sock.c b/tools/testing/selftests/net/tcp_ao/lib/sock.c
index 2e7b06a1a156..3916c8108da2 100644
--- a/tools/testing/selftests/net/tcp_ao/lib/sock.c
+++ b/tools/testing/selftests/net/tcp_ao/lib/sock.c
@@ -10,7 +10,8 @@
 const unsigned int test_server_port = 7010;
 int __test_listen_socket(int backlog, void *addr, size_t addr_sz)
 {
-	int err, sk = socket(test_family, SOCK_STREAM, IPPROTO_TCP);
+	int err, sk = socket(((struct sockaddr *)addr)->sa_family,
+			     SOCK_STREAM, IPPROTO_TCP);
 	long flags;
 
 	if (sk < 0)
@@ -302,6 +303,8 @@ int test_set_ao_info(int sk, struct tcp_ao_info_opt *in)
 int test_cmp_getsockopt_setsockopt(const struct tcp_ao_add *a,
 				   const struct tcp_ao_getsockopt *b)
 {
+	const struct sockaddr_in6 *a6 = (void *)&a->addr;
+	const struct sockaddr_in *b4 = (void *)&b->addr;
 	bool is_kdf_aes_128_cmac = false;
 	bool is_cmac_aes = false;
 
@@ -343,7 +346,14 @@ do {									\
 				b->key, a->key);
 		return -1;
 	}
-	if (memcmp(&b->addr, &a->addr, sizeof(b->addr))) {
+	if (a6->sin6_family == AF_INET6 &&
+	    IN6_IS_ADDR_V4MAPPED(&a6->sin6_addr)) {
+		if (b4->sin_family != AF_INET ||
+		    b4->sin_addr.s_addr != a6->sin6_addr.s6_addr32[3]) {
+			test_fail("getsockopt(): returned address is different");
+			return -1;
+		}
+	} else if (memcmp(&b->addr, &a->addr, sizeof(b->addr))) {
 		test_fail("getsockopt(): returned address is different");
 		return -1;
 	}
diff --git a/tools/testing/selftests/net/tcp_ao/rst.c b/tools/testing/selftests/net/tcp_ao/rst.c
index 883cddf377cf..145b08f66f65 100644
--- a/tools/testing/selftests/net/tcp_ao/rst.c
+++ b/tools/testing/selftests/net/tcp_ao/rst.c
@@ -170,6 +170,75 @@ static void test_server_passive_rst(unsigned int port)
 	synchronize_threads(); /* 6: server exits */
 }
 
+#ifndef IPV6_TEST
+static int test_listen_socket_v4mapped(unsigned int port)
+{
+	struct sockaddr_in6 addr = {
+		.sin6_family	= AF_INET6,
+		.sin6_port	= htons(port),
+	};
+	struct tcp_ao_add ao;
+	int sk;
+
+	sk = __test_listen_socket(1, &addr, sizeof(addr));
+
+	addr.sin6_port = 0;
+	addr.sin6_addr.s6_addr32[2] = htonl(0xffff);
+	addr.sin6_addr.s6_addr32[3] = this_ip_dest.a4.s_addr;
+
+	if (test_prepare_key_sockaddr(&ao, DEFAULT_TEST_ALGO, &addr,
+				      sizeof(addr), false, false,
+				      DEFAULT_TEST_PREFIX, 0, 100, 100, 0, 0,
+				      strlen(DEFAULT_TEST_PASSWORD),
+				      DEFAULT_TEST_PASSWORD))
+		test_error("test_prepare_key_sockaddr()");
+	if (setsockopt(sk, IPPROTO_TCP, TCP_AO_ADD_KEY, &ao, sizeof(ao)))
+		test_error("setsockopt(TCP_AO_ADD_KEY)");
+	if (test_verify_socket_key(sk, &ao))
+		test_error("test_verify_socket_key()");
+
+	return sk;
+}
+#endif
+
+static void test_server_listen_rst(unsigned int port)
+{
+	uint64_t before_cnt, after_cnt;
+	int sk, lsk;
+
+#ifdef IPV6_TEST
+	lsk = test_listen_socket(this_ip_addr, port, 1);
+	if (test_add_key(lsk, DEFAULT_TEST_PASSWORD, this_ip_dest, -1, 100, 100))
+		test_error("setsockopt(TCP_AO_ADD_KEY)");
+#else
+	lsk = test_listen_socket_v4mapped(port);
+#endif
+
+	synchronize_threads(); /* 1: MKT added => connect() */
+	if (test_wait_fd(lsk, TEST_TIMEOUT_SEC, 0))
+		test_error("test_wait_fd()");
+
+	sk = accept(lsk, NULL, NULL);
+	if (sk < 0)
+		test_error("accept()");
+
+	test_kill_sk(sk);
+	before_cnt = netstat_get_one("OutRsts", NULL);
+
+	synchronize_threads(); /* 2: accepted socket killed => send data */
+	synchronize_threads(); /* 3: client counters read => data sent */
+	synchronize_threads(); /* 4: client waited for the RST */
+	after_cnt = netstat_get_one("OutRsts", NULL);
+	if (after_cnt <= before_cnt)
+		test_fail("listen RST: OutRsts counter did not increase: %" PRIu64 " <= %" PRIu64,
+			  after_cnt, before_cnt);
+	else
+		test_ok("listen RST: counter OutRsts increased %" PRIu64 " => %" PRIu64,
+			before_cnt, after_cnt);
+
+	close(lsk);
+}
+
 static void *server_fn(void *arg)
 {
 	struct netstat *ns_before, *ns_after;
@@ -184,6 +253,8 @@ static void *server_fn(void *arg)
 	netstats_check(ns_before, ns_after, "server");
 	netstat_free(ns_after);
 	netstat_free(ns_before);
+
+	test_server_listen_rst(port++);
 	synchronize_threads(); /* exit */
 
 	synchronize_threads(); /* don't race to exit() - client exits */
@@ -433,6 +504,39 @@ static void test_client_passive_rst(unsigned int port)
 	test_assert_counters("client passive RST", &cnt1, &cnt2, TEST_CNT_GOOD);
 }
 
+static void test_client_listen_rst(unsigned int port)
+{
+	struct tcp_counters cnt1, cnt2;
+	int sk, dummy;
+
+	sk = socket(test_family, SOCK_STREAM, IPPROTO_TCP);
+	if (sk < 0)
+		test_error("socket()");
+
+	if (test_add_key(sk, DEFAULT_TEST_PASSWORD, this_ip_dest, -1, 100, 100))
+		test_error("setsockopt(TCP_AO_ADD_KEY)");
+
+	synchronize_threads(); /* 1: MKT added => connect() */
+	if (test_connect_socket(sk, this_ip_dest, port) <= 0)
+		test_error("failed to connect()");
+
+	trace_ao_event_expect(TCP_AO_MISMATCH, this_ip_dest, this_ip_addr,
+			      port, -1, 0, 0, 0, 1, 0, 0, 100, 100, -1);
+
+	if (test_get_tcp_counters(sk, &cnt1))
+		test_error("test_get_tcp_counters()");
+
+	synchronize_threads(); /* 2: accepted socket killed => send data */
+	test_skpair_client(sk, packet_sz, 1, TEST_CNT_BAD, &dummy);
+
+	synchronize_threads(); /* 4: client waited for the RST */
+	if (test_get_tcp_counters(sk, &cnt2))
+		test_error("test_get_tcp_counters()");
+
+	test_kill_sk(sk);
+	test_assert_counters("listen RST", &cnt1, &cnt2, TEST_CNT_BAD);
+}
+
 static void *client_fn(void *arg)
 {
 	struct netstat *ns_before, *ns_after;
@@ -448,12 +552,13 @@ static void *client_fn(void *arg)
 	netstat_free(ns_after);
 	netstat_free(ns_before);
 
+	test_client_listen_rst(port++);
 	synchronize_threads(); /* exit */
 	return NULL;
 }
 
 int main(int argc, char *argv[])
 {
-	test_init(15, server_fn, client_fn);
+	test_init(16, server_fn, client_fn);
 	return 0;
 }
-- 
2.43.0

